From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-x11-beta: mark broken for linux 5.19
Date: Fri, 12 Aug 2022 18:15:06 +0000
Message-ID: <186321.rc944701299@nixpkgs.nixlore.dev>
In-Reply-To: <186321.patch.074c21e2d312@nixpkgs.nixlore.dev>
References: <186321@nixpkgs.nixlore.dev> <186321.patch.074c21e2d312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186321#discussion_r944701299
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -34,6 +34,7 @@ rec {
>      openSha256 = "sha256-1bAr5dWZ4jnY3Uo2JaEz/rhw2HuW9LZ5bACmA1VG068=";
>      settingsSha256 = "sha256-j47LtP6FNTPfiXFh9KwXX8vZOQzlytA30ZfW9N5F2PY=";
>      persistencedSha256 = "sha256-hULBy0wnVpLH8I0L6O9/HfgvJURtE2whpXOgN/vb3Wo=";
> +    broken = kernel.kernelAtLeast "5.19";

Data comment is missing.
