From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Fri, 02 Apr 2021 18:51:16 +0000
Message-ID: <112477.rc606371947@nixpkgs.nixlore.dev>
In-Reply-To: <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r606371947
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
> @@ -14,70 +14,71 @@ let
> [...]
> +      beamPackages = self;
> +
> +      rebar = callPackage ../tools/build-managers/rebar { };
> +      rebar3 = callPackage ../tools/build-managers/rebar3 { };
> +
> +      # rebar3 port compiler plugin is required by buildRebar3
> +      pc_1_6_0 = callPackage ./pc { };
> +      pc = pc_1_6_0;

```suggestion
      pc = callPackage ./pc { };
```
