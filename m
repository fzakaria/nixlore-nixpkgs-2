From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaverwps: enable parallel build
Date: Fri, 28 Jan 2022 14:26:08 +0000
Message-ID: <156976.rc794549685@nixpkgs.nixlore.dev>
In-Reply-To: <156976.patch.bf01b5a0ffac@nixpkgs.nixlore.dev>
References: <156976@nixpkgs.nixlore.dev> <156976.patch.bf01b5a0ffac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156976#discussion_r794549685
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/reaver-wps/parallel-build.patch b/pkgs/tools/networking/reaver-wps/parallel-build.patch
> @@ -0,0 +1,11 @@
> +--- a/src/Makefile.in	2012-01-18 10:02:40.000000000 +0100

You'll probably need to apply the patch as well with something like `patches = [ ./parallel-build.patch ];`
