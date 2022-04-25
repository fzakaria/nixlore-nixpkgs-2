From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam-book: init at 0.0.14.fix
Date: Mon, 25 Apr 2022 03:58:22 +0000
Message-ID: <129176.rc857242924@nixpkgs.nixlore.dev>
In-Reply-To: <129176.rc854393988@nixpkgs.nixlore.dev>
References: <129176@nixpkgs.nixlore.dev> <129176.rc854393988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129176#discussion_r857242924
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/beam-book/add-HEAD-to-git-shortlog.patch b/pkgs/tools/misc/beam-book/add-HEAD-to-git-shortlog.patch
> @@ -0,0 +1,7 @@
> +--- a/bin/gitlog.sh	1969-12-31 18:00:01.000000000 -0600
> ++++ b/bin/gitlog.sh.fix	2021-07-03 12:07:09.851636280 -0500
> +@@ -1,3 +1,3 @@
> + #!/nix/store/ca5hi4m78vhqarchh9p71pl98lbpbh2f-bash-interactive-4.4-p23/bin/bash

Ahh. That was not quite clear from the review block. A bit of a moot point at this point though.

I upstreamed the change this patch implements to the source repository, so the script should just work now.
I can change this particular commit to either the latest release, or a pre-release version of the book, whichever is better.
