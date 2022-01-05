From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klee: init at 2.2
Date: Wed, 05 Jan 2022 12:59:38 +0000
Message-ID: <153014.rc778798966@nixpkgs.nixlore.dev>
In-Reply-To: <153014.patch.5f8f72c10c43@nixpkgs.nixlore.dev>
References: <153014@nixpkgs.nixlore.dev> <153014.patch.5f8f72c10c43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153014#discussion_r778798966
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/klee/default.nix b/pkgs/applications/science/logic/klee/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +      Additionally, there is a simple library for replaying computed inputs on
> +      native code (for closed programs). There is also a more complicated
> +      infrastructure for replaying the inputs generated for the POSIX/Linux
> +      emulation layer, which handles running native programs in an environment
> +      that matches a computed test input, including setting up files, pipes,
> +      environment variables, and passing command line arguments.
> +    '';
> +    homepage = "http://klee.github.io/";

```suggestion
    homepage = "https://klee.github.io/";
```
