From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjfx17: init at 17.0.0.1+1
Date: Thu, 20 Jan 2022 09:21:24 +0000
Message-ID: <155746.rc788554727@nixpkgs.nixlore.dev>
In-Reply-To: <155746.patch.f5091c6e5316@nixpkgs.nixlore.dev>
References: <155746@nixpkgs.nixlore.dev> <155746.patch.f5091c6e5316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155746#discussion_r788554727
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -100,13 +100,17 @@ rec {
> [...]
>    };
>  
>    gradle_6 = gen {
>      version = "6.9.2";
>      nativeVersion = "0.22-milestone-20";
>      sha256 = "13qyk3f6namw27ynh6nxljxpk9r3l12vxl3f0qpglprdf3c6ydcb";
>      defaultJava = jdk11;
> +    # Gradle 6 ships some binaires that are only available for some platforms

```suggestion
    # Gradle 6 ships some binaries that are only available for some platforms.
```
