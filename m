From: "utkarshgupta137" <utkarshgupta137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabai: 5.0.2 -> 5.0.3
Date: Tue, 02 May 2023 22:27:29 +0000
Message-ID: <225475.c1532235125@nixpkgs.nixlore.dev>
In-Reply-To: <225475@nixpkgs.nixlore.dev>
References: <225475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225475#issuecomment-1532235125
X-GitHub-Login: utkarshgupta137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can replace the sha256 with an empty string or `sha256-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX` & update the version. `nix-build` will then fail & give you the correct SHA.
