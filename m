From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.logica: init at 1.3.13
Date: Thu, 06 May 2021 08:17:43 +0000
Message-ID: <121469.rc627184510@nixpkgs.nixlore.dev>
In-Reply-To: <121469.patch.af3ae7eff5cc@nixpkgs.nixlore.dev>
References: <121469@nixpkgs.nixlore.dev> <121469.patch.af3ae7eff5cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121469#discussion_r627184510
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29325,6 +29325,8 @@ in
>  
>    leo3-bin = callPackage ../applications/science/logic/leo3/binary.nix {};
>  
> +  logica = python3.pkgs.callPackage ../applications/science/logic/logica {};

```suggestion
  logica = callPackage ../applications/science/logic/logica { };
```
