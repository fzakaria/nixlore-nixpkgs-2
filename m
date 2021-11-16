From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] testEqualDerivation: init
Date: Tue, 16 Nov 2021 12:47:09 +0000
Message-ID: <126718.rc750237063@nixpkgs.nixlore.dev>
In-Reply-To: <126718.patch.0edf0fd22074@nixpkgs.nixlore.dev>
References: <126718@nixpkgs.nixlore.dev> <126718.patch.0edf0fd22074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126718#discussion_r750237063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hello/default.nix b/pkgs/applications/misc/hello/default.nix
> @@ -16,8 +18,16 @@ stdenv.mkDerivation rec {
>  
>    doCheck = true;
>  
> -  passthru.tests.version =
> -    testVersion { package = hello; };
> +  passthru.tests = {
> +    version =
> +      testVersion { package = hello; };

```suggestion
    version = testVersion { package = hello; };
```
