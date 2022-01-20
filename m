From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openjfx17: init at 17.0.0.1+1
Date: Thu, 20 Jan 2022 09:21:39 +0000
Message-ID: <155746.rc788554940@nixpkgs.nixlore.dev>
In-Reply-To: <155746.patch.f5091c6e5316@nixpkgs.nixlore.dev>
References: <155746@nixpkgs.nixlore.dev> <155746.patch.f5091c6e5316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155746#discussion_r788554940
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -100,13 +100,17 @@ rec {
>      nativeVersion = "0.22-milestone-21";
>      sha256 = "00h3z0vxc4hv31sc71gb88r8yabyqgz304wpr0bxhbx2d14f11mm";
>      defaultJava = jdk17;
> +    # Gradle 7 ships some binaires that are only available for some platforms

```suggestion
    # Gradle 7 ships some binaries that are only available for some platforms.
```
