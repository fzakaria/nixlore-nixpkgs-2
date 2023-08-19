From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teensy-cmake-macros: init at unstable-2023-04-15
Date: Sat, 19 Aug 2023 19:55:36 +0000
Message-ID: <248797.rc1299246027@nixpkgs.nixlore.dev>
In-Reply-To: <248797.patch.b632ba2fc5a4@nixpkgs.nixlore.dev>
References: <248797@nixpkgs.nixlore.dev> <248797.patch.b632ba2fc5a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248797#discussion_r1299246027
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/teensy-cmake-macros/hook.nix b/pkgs/development/embedded/teensy-cmake-macros/hook.nix
> @@ -0,0 +1,18 @@
> +{ lib
> +, makeSetupHook
> +, teensy-cmake-macros
> +}:
> +
> +makeSetupHook
> +{

```suggestion
makeSetupHook {
```

Consistency.
