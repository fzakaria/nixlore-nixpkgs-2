From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c2ffi: init at 2021-06-16
Date: Thu, 15 Apr 2021 20:44:29 +0000
Message-ID: <119564.rc614379109@nixpkgs.nixlore.dev>
In-Reply-To: <119564.patch.aaeb941fcc28@nixpkgs.nixlore.dev>
References: <119564@nixpkgs.nixlore.dev> <119564.patch.aaeb941fcc28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119564#discussion_r614379109
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/c2ffi/default.nix b/pkgs/development/tools/misc/c2ffi/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  # This isn't much, but...
> +  doInstallCheck = true;
> +  installCheckPhase = "$out/bin/c2ffi --help 2>&1 >/dev/null";
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/rpav/c2ffi";
> +    description = "An LLVM based tool for extracting definitions from C, C++, and Objective C header files for use with foreign function call interfaces.";

```suggestion
    description = "An LLVM based tool for extracting definitions from C, C++, and Objective C header files for use with foreign function call interfaces";
```
