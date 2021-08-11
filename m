From: "jpetrucciani" <jpetrucciani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossutil: init at 1.7.6
Date: Wed, 11 Aug 2021 14:09:44 +0000
Message-ID: <133413.rc686869328@nixpkgs.nixlore.dev>
In-Reply-To: <133413.rc686349854@nixpkgs.nixlore.dev>
References: <133413@nixpkgs.nixlore.dev> <133413.rc686349854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133413#discussion_r686869328
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ossutil/use_go_mod.patch b/pkgs/tools/admin/ossutil/use_go_mod.patch
> @@ -0,0 +1,125 @@
> +From 64067e979fb24ffb198a0c4eca718e81b63f514e Mon Sep 17 00:00:00 2001

This patch file has been removed, I've opened a PR on the original repo [here](https://github.com/aliyun/ossutil/pull/155), and this now uses fetchpatch!
