From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openxr-hpp: init at 1.0.26
Date: Fri, 13 Dec 2024 18:41:36 +0000
Message-ID: <206491.rc1884342074@nixpkgs.nixlore.dev>
In-Reply-To: <206491.patch.9a0066b97318@nixpkgs.nixlore.dev>
References: <206491@nixpkgs.nixlore.dev> <206491.patch.9a0066b97318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206491#discussion_r1884342074
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openxr-hpp/default.nix b/pkgs/development/libraries/openxr-hpp/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  doCheck = true;
> +  checkInputs = [ gtest ];
> +
> +  meta = with lib; {
> +    description = "Open-Source OpenXR C++ language projection";
> +    homepage = "https://github.com/KhronosGroup/OpenXR-Hpp";
> +    license = licenses.asl20;

Let's add changelog:

```suggestion
    changelog = "https://github.com/KhronosGroup/OpenXR-Hpp/releases/tag/release-${version}";
    license = licenses.asl20;
```
