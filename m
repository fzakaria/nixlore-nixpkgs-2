From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caliper: init add 2.8.0
Date: Thu, 07 Mar 2024 21:31:05 +0000
Message-ID: <198721.rc1516859992@nixpkgs.nixlore.dev>
In-Reply-To: <198721.patch.3265d559d2fa@nixpkgs.nixlore.dev>
References: <198721@nixpkgs.nixlore.dev> <198721.patch.3265d559d2fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198721#discussion_r1516859992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/caliper/default.nix b/pkgs/development/libraries/caliper/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +       "-DWITH_ROCTX=${onOffBool withRocm}"
> +       "-DWITH_ADIAK=ON"
> +       "-DWITH_PAPI=ON"
> +       "-DWITH_SAMPLER=ON"
> +       "-DWITH_GOTCHA=OFF"
> +       "-DWITH_SOSFLOW=OFF"
> +       "-DBUILD_TESTING=OFF"
> +       "-DBUILD_DOCS=OFF"

```suggestion
     "-DWITH_LIBPFM=${onOffBool libpfmSupport}"
     "-DWITH_FORTRAN=${onOffBool withFortran}"
     "-DWITH_CUPTI=${onOffBool withCuda}"
     "-DWITH_NVTX=${onOffBool withCuda}"
     "-DWITH_ROCTRACER=${onOffBool withRocm}"
     "-DWITH_LIBUNWIND=${onOffBool libunwindSupport}"
     "-DWITH_ROCTX=${onOffBool withRocm}"
     "-DWITH_ADIAK=ON"
     "-DWITH_PAPI=ON"
     "-DWITH_SAMPLER=ON"
     "-DWITH_GOTCHA=OFF"
     "-DWITH_SOSFLOW=OFF"
     "-DBUILD_TESTING=OFF"
     "-DBUILD_DOCS=OFF"
```
that formatting is kinda off
