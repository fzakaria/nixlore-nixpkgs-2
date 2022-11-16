From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.latexify-py: init at 0.2.0
Date: Wed, 16 Nov 2022 00:15:12 +0000
Message-ID: <201349.rc1023379816@nixpkgs.nixlore.dev>
In-Reply-To: <201349.patch.1cd546a22b65@nixpkgs.nixlore.dev>
References: <201349@nixpkgs.nixlore.dev> <201349.patch.1cd546a22b65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201349#discussion_r1023379816
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5055,6 +5055,8 @@ self: super: with self; {
>  
>    latexcodec = callPackage ../development/python-modules/latexcodec { };
>  
> +  latexify = callPackage ../development/python-modules/latexify { };

```suggestion
  latexify-py = callPackage ../development/python-modules/latexify-py { };
```
