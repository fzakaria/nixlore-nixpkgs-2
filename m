From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dart: 2.18.4 -> 2.19.3, refactor, and add tests
Date: Mon, 13 Mar 2023 23:08:22 +0000
Message-ID: <219875.rc1134704470@nixpkgs.nixlore.dev>
In-Reply-To: <219875.patch.d8164446a474@nixpkgs.nixlore.dev>
References: <219875@nixpkgs.nixlore.dev> <219875.patch.d8164446a474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219875#discussion_r1134704470
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/default.nix b/pkgs/development/compilers/dart/default.nix
> @@ -72,4 +91,4 @@ stdenv.mkDerivation {
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];

darwin breaks

```
Info: Compiling with sound null safety
Error: AOT compilation failed
ProcessException: No such file or directory
  Command: codesign -o linker-signed -f -s - /private/tmp/nix-build-dart-test-compile.drv-0/hello.exe
error: builder for '/nix/store/8zz4c6w3h9kjg81f93qmz40p10iz75py-dart-test-compile.drv' failed with exit code 64;
```
