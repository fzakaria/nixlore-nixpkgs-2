From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocwmma: init at 0.8-5.3.3
Date: Thu, 24 Nov 2022 17:07:41 +0000
Message-ID: <202685.rc1031721570@nixpkgs.nixlore.dev>
In-Reply-To: <202685.rc1031663732@nixpkgs.nixlore.dev>
References: <202685@nixpkgs.nixlore.dev> <202685.rc1031663732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202685#discussion_r1031721570
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocwmma/default.nix b/pkgs/development/libraries/rocwmma/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +    rocm-cmake
> +    hip
> +  ];
> +
> +  buildInputs = [
> +    rocm-runtime
> +    rocm-device-libs
> +    rocm-comgr

That's surprising, turns out they weren't needed at all, even for tests and samples.
At this point I just half-assume they're needed for these derivations.
