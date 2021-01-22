From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elfutils: 0.180 -> 0.182, fix building under musl
Date: Fri, 22 Jan 2021 00:18:15 +0000
Message-ID: <110405.rc562282847@nixpkgs.nixlore.dev>
In-Reply-To: <110405.patch.d96a69c9639b@nixpkgs.nixlore.dev>
References: <110405@nixpkgs.nixlore.dev> <110405.patch.d96a69c9639b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110405#discussion_r562282847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/musl-obstack/default.nix b/pkgs/os-specific/linux/musl-obstack/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "void-linux";
> +    repo = "musl-obstack";
> +    rev = "d0493f4726835a08c5a145bce42b61a65847c6a9";
> +    sha256 = "v0RTnrqAmJfOeGsJFc04lqFR8QZhYiLyvy8oRYiuC80=";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook pkgconfig ];

```suggestion
  nativeBuildInputs = [ autoreconfHook pkg-config ];
```
