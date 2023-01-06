From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gradle: use gradle properties instead of wrapper
Date: Fri, 06 Jan 2023 21:46:52 +0000
Message-ID: <207308.rc1063828894@nixpkgs.nixlore.dev>
In-Reply-To: <207308.patch.7157bd797b11@nixpkgs.nixlore.dev>
References: <207308@nixpkgs.nixlore.dev> <207308.patch.7157bd797b11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207308#discussion_r1063828894
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -23,104 +23,133 @@ rec {
> [...]
> +      # Set to true if this Gradle version supports JVM toolchains
> +      # (see here for more info: https://docs.gradle.org/current/userguide/toolchains.html#sec:consuming).
> +      #
> +      # Toolchains were added in Gradle 6.7. For >=6.7 versions, set this to
> +      # true (or false if you want to disable this package's toolchain support).
> +      # For <6.7 versions, set this to false or passthru.tests will fail!
> +      #
> +      # If true, this will enable the 'toolchains' attreibute and generate a

```suggestion
      # If true, this will enable the 'toolchains' attribute and generate a
```
