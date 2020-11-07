From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.emv: init at 1.0.11
Date: Sat, 07 Nov 2020 18:42:44 +0000
Message-ID: <102846.rc519205732@nixpkgs.nixlore.dev>
In-Reply-To: <102846.patch.7d8631190a8e@nixpkgs.nixlore.dev>
References: <102846@nixpkgs.nixlore.dev> <102846.patch.7d8631190a8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102846#discussion_r519205732
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1896,6 +1896,8 @@ in {
>  
>    emcee = callPackage ../development/python-modules/emcee { };
>  
> +  emv = disabledIf (pythonOlder "3.4") (callPackage ../development/python-modules/emv { });

please move inside expression
```suggestion
  emv = callPackage ../development/python-modules/emv { };
```
