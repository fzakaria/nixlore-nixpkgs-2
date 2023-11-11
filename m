From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] sourcehut: update all component; lots of fixes
Date: Sat, 11 Nov 2023 12:52:26 +0000
Message-ID: <245394.rc1390221849@nixpkgs.nixlore.dev>
In-Reply-To: <245394.rc1367957748@nixpkgs.nixlore.dev>
References: <245394@nixpkgs.nixlore.dev> <245394.rc1367957748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245394#discussion_r1390221849
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/service.nix b/nixos/modules/services/misc/sourcehut/service.nix
> @@ -108,7 +108,7 @@ let
>        #SocketBindDeny = "any";
>        SystemCallFilter = [
>          "@system-service"
> -        "~@aio" "~@keyring" "~@memlock" "~@privileged" "~@resources" "~@timer"
> +        "~@aio" "~@keyring" "~@memlock" "~@privileged" "~@timer"

This can be done in a separate PR. I'm not willing to introduce _even more_ invasive changes here at this point, just to be sure.
