From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aws-workspaces: Couldn't find a valid ICU package installed on the system.
Date: Mon, 06 Jun 2022 09:01:36 +0000
Message-ID: <176260.c1147223928@nixpkgs.nixlore.dev>
In-Reply-To: <176260@nixpkgs.nixlore.dev>
References: <176260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176260#issuecomment-1147223928
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround:

`NIXPKGS_ALLOW_UNFREE=1 nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/21.11.tar.gz -p aws-workspaces --run workspacesclient`
