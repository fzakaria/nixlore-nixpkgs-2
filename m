From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bcc: 0.24.0 -> 0.25.0; bpftrace: 0.15.0 -> 0.16.0
Date: Sun, 04 Sep 2022 18:09:51 +0000
Message-ID: <189078.rc962350059@nixpkgs.nixlore.dev>
In-Reply-To: <189078.patch.c09962fb2c52@nixpkgs.nixlore.dev>
References: <189078@nixpkgs.nixlore.dev> <189078.patch.c09962fb2c52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189078#discussion_r962350059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bpftrace/default.nix b/pkgs/os-specific/linux/bpftrace/default.nix
> @@ -9,44 +9,15 @@
> [...]
> -    sha256 = "sha256-9adZAKSn00W2yNwVDbVB1/O5Y+10c4EkVJGCHyd4Tgg=";
> +    sha256 = "sha256-S43KS/qpzxU+Sgkcud4Cyx4yRjaT6SZzLv6R6bg5I2w=";
>    };
>  
> -  patches = [
> -    # Pull upstream fix for binutils-2.39:
> -    #   https://github.com/iovisor/bpftrace/pull/2328
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
