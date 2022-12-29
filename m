From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/types: make `either` expose submodules
Date: Thu, 29 Dec 2022 21:55:31 +0000
Message-ID: <208227.rc1059162146@nixpkgs.nixlore.dev>
In-Reply-To: <208227.patch.e8fba92ebbc0@nixpkgs.nixlore.dev>
References: <208227@nixpkgs.nixlore.dev> <208227.patch.e8fba92ebbc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208227#discussion_r1059162146
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/certmgr.nix b/nixos/modules/services/security/certmgr.nix
> @@ -118,7 +118,7 @@ in
>            service = mkOption {
>              type = nullOr str;
>              default = null;
> -            description = lib.mdDoc "The service on which to perform \<action\> after fetching.";
> +            description = lib.mdDoc "The service on which to perform `action` after fetching.";

```suggestion
            description = lib.mdDoc "The service on which to perform {option}`action` after fetching.";
```

Not that it matters at this point.
