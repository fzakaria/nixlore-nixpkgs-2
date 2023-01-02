From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaultenv: 0.14 -> 0.15.1.
Date: Mon, 02 Jan 2023 12:53:09 +0000
Message-ID: <208509.rc1060015470@nixpkgs.nixlore.dev>
In-Reply-To: <208509.rc1059707741@nixpkgs.nixlore.dev>
References: <208509@nixpkgs.nixlore.dev> <208509.rc1059707741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208509#discussion_r1060015470
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/vaultenv/default.nix b/pkgs/development/tools/haskell/vaultenv/default.nix
> @@ -96,8 +98,4 @@ mkDerivation rec {
>    description = "Runs processes with secrets from HashiCorp Vault";
>    license = lib.licenses.bsd3;
>    maintainers = with lib.maintainers; [ lnl7 manveru ];

> Could you retarget this PR to the `haskell-updates` branch? We generally ask all Haskell-related PRs to be targeted to that branch.

Done.

> Also, if you use `vaultenv`, maybe you'd consider adding yourself as a maintainer here?

No, sorry, I don't have the time to be an official maintainer.
