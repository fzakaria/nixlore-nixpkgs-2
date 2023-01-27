From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papeer: init at 0.7.0
Date: Fri, 27 Jan 2023 19:02:05 +0000
Message-ID: <212803.rc1089318163@nixpkgs.nixlore.dev>
In-Reply-To: <212803.rc1088503301@nixpkgs.nixlore.dev>
References: <212803@nixpkgs.nixlore.dev> <212803.rc1088503301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212803#discussion_r1089318163
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/papeer/default.nix b/pkgs/tools/text/papeer/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  vendorHash = "sha256-M9fe0hHC/u4b36V7Ux/Z/hBgZjYS0Ve50ftPLT4CiAg=";
> +
> +  doCheck = false; # uses network
> +
> +  meta = src.meta // {
> +    description = "Convert websites into ebooks and markdown";
> +    license = lib.licenses.free;

> If you aren't a lawyer then keep silent.

Not being a lawyer does not imply either not being affected by laws, nor knowing a thing or other about them.

Some time ago I went through a similar situation: a software without explicit license. I reached the upstream asking for a license and they put a simple explicit MIT one.

As a precaution I decided to manifest this concern.

> They published code without licensing conditions, that makes it free.

This is not how copyright works. A quick Google returns:

https://www.synopsys.com/blogs/software-security/unlicensed-open-source-scenarios/

> In the U.S. and many other places, creative work (including software) is protected by **exclusive copyright by default**. This means that no one can legally use, copy, distribute, or modify that software without explicit permission from the creator/author. This permission comes in the form of a license that grants the right to do so. Without that license, **the baseline assumption is that you do not have permission to use the software**.

Again, I am not a lawyer. However I will not stay silent when there are plausible reasons of concern.
