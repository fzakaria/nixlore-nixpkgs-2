From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: Fix systemd-{cryptenroll,cryptsetup} TPM2 and FIDO2 support (attempt #3)
Date: Sun, 04 Sep 2022 06:56:21 +0000
Message-ID: <189676.rc962261299@nixpkgs.nixlore.dev>
In-Reply-To: <189676.patch.f42cdfe227d9@nixpkgs.nixlore.dev>
References: <189676@nixpkgs.nixlore.dev> <189676.patch.f42cdfe227d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189676#discussion_r962261299
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cryptsetup/relative-token-path.patch b/pkgs/os-specific/linux/cryptsetup/relative-token-path.patch
> @@ -0,0 +1,18 @@
> +diff --git a/lib/luks2/luks2_token.c b/lib/luks2/luks2_token.c

https://github.com/NixOS/nixpkgs/pull/179823#discussion_r927352181

> please make `relative-token-path.patch` `git format-patch`-style, and add the explanation in the "commit message". That way it won't need to be explained over and over again, but lives alongside the patch.
