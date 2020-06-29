From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] nomad: 0.10.2 -> 0.10.5
Date: Mon, 29 Jun 2020 20:15:30 +0000
Message-ID: <91769.c651336116@nixpkgs.nixlore.dev>
In-Reply-To: <91769@nixpkgs.nixlore.dev>
References: <91769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91769#issuecomment-651336116
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi and thank you!

Changes to the stable branch (here, 20.03) should go to the corresponding release branch (release-20.03) from which Hydra will build them and eventually (when tests succeed) the channel scripts will promote the nixos-20.03 branch to that succesful commit. Please rebase on release-20.03. :smiley:
