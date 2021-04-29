From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hunter: init at 1.3.5
Date: Thu, 29 Apr 2021 23:23:45 +0000
Message-ID: <120084.rc623481275@nixpkgs.nixlore.dev>
In-Reply-To: <120084.patch.c14752e34573@nixpkgs.nixlore.dev>
References: <120084@nixpkgs.nixlore.dev> <120084.patch.c14752e34573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120084#discussion_r623481275
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hunter/default.nix b/pkgs/applications/misc/hunter/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +      url =
> +        "https://github.com/06kellyjac/hunter/commit/b0be49a82191a4420b6900737901a71140433efd.diff";
> +      sha256 = "sha256-ctxoDwyIJgEhMbMUfrjCTy2SeMUQqMi971szrqEOJeg=";
> +    })
> +    (fetchpatch {
> +      name = "chore-cargo-upgrade-+-cargo-update";
> +      url =
> +        "https://github.com/06kellyjac/hunter/commit/1b8de9248312878358afaf1dac569ebbccc4321a.diff";

```suggestion
      url = "https://github.com/06kellyjac/hunter/commit/a5943578e1ee679c8bc51b0e686c6dddcf74da2a.diff";
      sha256 = "sha256-eOwBFfW5m8tPnu+whWY/53X9CaqiVj2WRr25G+Yy7qE=";
    })
    (fetchpatch {
      name = "fix-accessing-core-when-moved-with-another-clone";
      url = "https://github.com/06kellyjac/hunter/commit/2e95cc567c751263f8c318399f3c5bb01d36962a.diff";
      sha256 = "sha256-yTzIXUw5qEaR2QZHwydg0abyZVXfK6fhJLVHBI7EAro=";
    })
    (fetchpatch {
      name = "fix-resolve-breaking-changes-from-package-updates";
      url = "https://github.com/06kellyjac/hunter/commit/2484f0db580bed1972fd5000e1e949a4082d2f01.diff";
      sha256 = "sha256-K+WUxEr1eE68XejStj/JwQpMHlhkiOw6PmiSr1GO0kc=";
    })
  ];

  cargoPatches = [
    (fetchpatch {
      name = "chore-cargo-update";
      url = "https://github.com/06kellyjac/hunter/commit/b0be49a82191a4420b6900737901a71140433efd.diff";
      sha256 = "sha256-ctxoDwyIJgEhMbMUfrjCTy2SeMUQqMi971szrqEOJeg=";
    })
    (fetchpatch {
      name = "chore-cargo-upgrade-+-cargo-update";
      url = "https://github.com/06kellyjac/hunter/commit/1b8de9248312878358afaf1dac569ebbccc4321a.diff";
```
