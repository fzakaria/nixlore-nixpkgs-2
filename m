From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cantools: init at 38.0.2
Date: Sun, 10 Sep 2023 22:47:20 +0000
Message-ID: <232392.rc1320877668@nixpkgs.nixlore.dev>
In-Reply-To: <232392.patch.52de239082e5@nixpkgs.nixlore.dev>
References: <232392@nixpkgs.nixlore.dev> <232392.patch.52de239082e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232392#discussion_r1320877668
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cantools/default.nix b/pkgs/development/python-modules/cantools/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "cantools"
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/cantools/cantools";
> +    description = "CAN bus tools.";

```suggestion
    description = "CAN bus tools";
```
