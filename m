From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 148 -> 150
Date: Mon, 29 Jun 2020 11:17:37 +0000
Message-ID: <91713.rc446892288@nixpkgs.nixlore.dev>
In-Reply-To: <91713.patch.8b9e7fd50dc7@nixpkgs.nixlore.dev>
References: <91713@nixpkgs.nixlore.dev> <91713.patch.8b9e7fd50dc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91713#discussion_r446892288
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
> @@ -16,16 +16,17 @@ let
> [...]
> -    sha256 = "1fx3wq5bv12pjcpkd7lvis0vg50apzwvxa5jvcs2dv1r8385wchz";
> +    sha256 = "1158vxgslj33dp1iazllxiwiarlvmc2cayl4y8ckm35v4is9nkrr";
>    };
>  
>    outputs = [ "out" "man" ];
>  
>    patches = [
> +    ./file-5.39-compat.patch

This was now merged. Could you fetch `https://salsa.debian.org/reproducible-builds/diffoscope/commit/4cf884c08c7a48d3ca6c83744a84f114b5eb13cf.patch` with `fetchpatch`?
