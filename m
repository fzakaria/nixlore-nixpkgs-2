From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbrelay: init at 0.9
Date: Tue, 29 Mar 2022 23:59:20 +0000
Message-ID: <166321.rc838000758@nixpkgs.nixlore.dev>
In-Reply-To: <166321.patch.6a5b83906950@nixpkgs.nixlore.dev>
References: <166321@nixpkgs.nixlore.dev> <166321.patch.6a5b83906950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166321#discussion_r838000758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10420,6 +10420,8 @@ in {
>  
>    urwid-readline = callPackage ../development/python-modules/urwid-readline { };
>  
> +  usbrelay_py = callPackage ../os-specific/linux/usbrelay/python.nix { };

```suggestion
  usbrelay-py = callPackage ../os-specific/linux/usbrelay/python.nix { };
```
