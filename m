From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.perfplot: Unbreak package
Date: Mon, 15 Aug 2022 21:28:22 +0000
Message-ID: <186765.rc946143748@nixpkgs.nixlore.dev>
In-Reply-To: <186765.patch.fec5e33991ba@nixpkgs.nixlore.dev>
References: <186765@nixpkgs.nixlore.dev> <186765.patch.fec5e33991ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186765#discussion_r946143748
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/x21/default.nix b/pkgs/development/python-modules/x21/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  pythonImportsCheck = [ "x21" ];
> +
> +  meta = with lib; {
> +    description = "Meshzoo dependency";
> +    homepage = "https://pypi.org/project/x21";
> +    # Unspecified license therefore unfree
> +    license = licenses.unfree;

This is also

```
  sourceProvenance = with sourceTypes; [ binaryNativeCode ];
```
