From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Asphyxia core: init at 1.40d
Date: Sat, 19 Nov 2022 00:04:12 +0000
Message-ID: <201579.rc1026985274@nixpkgs.nixlore.dev>
In-Reply-To: <201579.patch.44ffc5c3eec4@nixpkgs.nixlore.dev>
References: <201579@nixpkgs.nixlore.dev> <201579.patch.44ffc5c3eec4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201579#discussion_r1026985274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -23,12 +23,12 @@ In addition to numerous new and upgraded packages, this release has the followin
> [...]
> -     build configuration. To cross compile, set `buildPlatform` to a different
> -     value.
> +  - `hostPlatform` is the platform or "`system`" string of the NixOS system
> +    described by the configuration.
> +  - `buildPlatform` is the platform that is responsible for building the NixOS
> +    configuration. It defaults to the `hostPlatform`, for a non-cross
> +    build configuration. To cross compile, set `buildPlatform` to a different
> +    value.

Please move all the unrelated changes into another PR.
