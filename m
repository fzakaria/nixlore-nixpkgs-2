From: "pjjw" <pjjw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elfutils: 0.180 -> 0.182, fix building under musl
Date: Fri, 22 Jan 2021 20:51:40 +0000
Message-ID: <110405.rc562903966@nixpkgs.nixlore.dev>
In-Reply-To: <110405.rc562485968@nixpkgs.nixlore.dev>
References: <110405@nixpkgs.nixlore.dev> <110405.rc562485968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110405#discussion_r562903966
X-GitHub-Login: pjjw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/musl-obstack/default.nix b/pkgs/os-specific/linux/musl-obstack/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/void-linux/musl-obstack";
> +    description =
> +      "An extraction of the obstack functions and macros from GNU libiberty for use with musl-libc";
> +    platforms = platforms.linux;
> +    license = licenses.gpl2;

gah thanks for the catch, swear i fixed this already, must have lost it in a rebase.
