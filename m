From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocwmma: init at 0.8-5.3.3
Date: Mon, 28 Nov 2022 04:48:57 +0000
Message-ID: <202685.rc1033124547@nixpkgs.nixlore.dev>
In-Reply-To: <202685.rc1033006244@nixpkgs.nixlore.dev>
References: <202685@nixpkgs.nixlore.dev> <202685.rc1033006244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202685#discussion_r1033124547
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocwmma/default.nix b/pkgs/development/libraries/rocwmma/default.nix
> @@ -0,0 +1,157 @@
> [...]
> +, texlive ? null
> +, doxygen ? null
> +, sphinx ? null
> +, python3Packages ? null
> +, buildTests ? false
> +, buildSamples ? false
> +, buildDocs ? false
> +, gpuTargets ? null # gpuTargets = [ "gfx908:xnack-" "gfx90a:xnack-" "gfx90a:xnack+" ... ]

I was under the impression it was to not include those packages and make the closure smaller.
If it's not, I'll change it.
