From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] treewide: some desktop file cleanups
Date: Tue, 22 Feb 2022 14:17:38 +0000
Message-ID: <161374.rc811993903@nixpkgs.nixlore.dev>
In-Reply-To: <161374.patch.55d5f7c1a406@nixpkgs.nixlore.dev>
References: <161374@nixpkgs.nixlore.dev> <161374.patch.55d5f7c1a406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161374#discussion_r811993903
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/smartgithg/default.nix b/pkgs/applications/version-management/smartgithg/default.nix
> @@ -76,12 +76,10 @@ stdenv.mkDerivation rec {
> [...]
> -      Keywords=git
> -      StartupWMClass=${name}
> -      Version=1.0
> -      Encoding=UTF-8
> -    '';
> +    startupWMClass = name;
> +    extraDesktopEntries = {
> +      Keywords= "git";

```suggestion
      Keywords = "git";
```
