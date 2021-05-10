From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tor: fixes for settings.HidServAuth
Date: Mon, 10 May 2021 13:04:51 +0000
Message-ID: <122439.rc629341391@nixpkgs.nixlore.dev>
In-Reply-To: <122439.rc629277848@nixpkgs.nixlore.dev>
References: <122439@nixpkgs.nixlore.dev> <122439.rc629277848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122439#discussion_r629341391
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
> @@ -715,7 +715,7 @@ in
>                (submodule {
>                  options = {
>                    onion = mkOption {
> -                    type = strMatching "[a-z2-7]{16}(\\.onion)?";
> +                    type = strMatching "[a-z2-7]{16,56}(\\.onion)?";

I have removed this commit from the PR.
