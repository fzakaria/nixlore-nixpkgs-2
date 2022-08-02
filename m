From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs: 2022-05 -> 2022-09
Date: Tue, 02 Aug 2022 14:44:27 +0000
Message-ID: <179396.rc935687115@nixpkgs.nixlore.dev>
In-Reply-To: <179396.rc935627729@nixpkgs.nixlore.dev>
References: <179396@nixpkgs.nixlore.dev> <179396.rc935627729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179396#discussion_r935687115
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-bcachefs-bio.c-fix.patch b/pkgs/os-specific/linux/kernel/linux-bcachefs-bio.c-fix.patch
> @@ -0,0 +1,75 @@
> +diff --git a/block/bio.c b/block/bio.c

I am confused, so we can't use the upstream patch because of? Please add that as a comment that the next person knows that, too.
