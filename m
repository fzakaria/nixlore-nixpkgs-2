From: "jpetrucciani" <jpetrucciani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossutil: init at 1.7.6
Date: Tue, 10 Aug 2021 22:16:27 +0000
Message-ID: <133413.rc686357626@nixpkgs.nixlore.dev>
In-Reply-To: <133413.rc686349854@nixpkgs.nixlore.dev>
References: <133413@nixpkgs.nixlore.dev> <133413.rc686349854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133413#discussion_r686357626
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/ossutil/use_go_mod.patch b/pkgs/tools/admin/ossutil/use_go_mod.patch
> @@ -0,0 +1,125 @@
> +From 64067e979fb24ffb198a0c4eca718e81b63f514e Mon Sep 17 00:00:00 2001

So I got this patch from adding a commit to [my fork of that repo](https://github.com/jpetrucciani/ossutil/commit/64067e979fb24ffb198a0c4eca718e81b63f514e) (and originally I was fetching directly from that, but a friend suggested I just add the patch into my PR here) - I do plan on trying to make a PR to the original repo, however there was a [previous PR trying to make that change](https://github.com/aliyun/ossutil/pull/147/files) as well that hadn't been replied to that was no longer working (as the dependencies had changed on the main repo)
