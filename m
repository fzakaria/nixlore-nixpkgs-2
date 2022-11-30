From: "evan-goode" <evan-goode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] processing: 3 -> 4.1.1
Date: Wed, 30 Nov 2022 16:39:39 +0000
Message-ID: <192148.rc1036203401@nixpkgs.nixlore.dev>
In-Reply-To: <192148.rc1036128969@nixpkgs.nixlore.dev>
References: <192148@nixpkgs.nixlore.dev> <192148.rc1036128969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192148#discussion_r1036203401
X-GitHub-Login: evan-goode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/processing/default.nix b/pkgs/applications/graphics/processing/default.nix
> @@ -1,73 +1,78 @@
> [...]
> +    sha256 = "NVMYiCd+koNCJ6X3EiRx1Aj+T5uAMSJ9juMmB5Os+zc=";
> +  };
>  
> +in
>  stdenv.mkDerivation rec {
>    pname = "processing";
> -  version = "3.5.4";
> +  version = "1286-4.0.1";

Yes, I've changed it to just be 

```
version = "4.1.1";
```
and have a separate variable for the `buildNumber`.
