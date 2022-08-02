From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs: 2022-05 -> 2022-09
Date: Tue, 02 Aug 2022 14:51:58 +0000
Message-ID: <179396.rc935696211@nixpkgs.nixlore.dev>
In-Reply-To: <179396.rc935627729@nixpkgs.nixlore.dev>
References: <179396@nixpkgs.nixlore.dev> <179396.rc935627729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179396#discussion_r935696211
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-bcachefs-bio.c-fix.patch b/pkgs/os-specific/linux/kernel/linux-bcachefs-bio.c-fix.patch
> @@ -0,0 +1,75 @@
> +diff --git a/block/bio.c b/block/bio.c

I don't know why we can't just patch normally either, that's the thing.
It just doesn't work.
