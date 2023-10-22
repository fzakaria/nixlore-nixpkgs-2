From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] sourcehut: update all component; lots of fixes
Date: Sun, 22 Oct 2023 19:29:50 +0000
Message-ID: <245394.rc1367957748@nixpkgs.nixlore.dev>
In-Reply-To: <245394.patch.88a3d2a0b43e@nixpkgs.nixlore.dev>
References: <245394@nixpkgs.nixlore.dev> <245394.patch.88a3d2a0b43e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245394#discussion_r1367957748
X-GitHub-Login: h7x4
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

I believe this is a shorter way to say the same thing.

```suggestion
        "~@aio @keyring @memlock @privileged @timer"
```
