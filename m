From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] keen4: Fix ShellCheck lints
Date: Fri, 19 Nov 2021 12:45:59 +0000
Message-ID: <146610.rc753162037@nixpkgs.nixlore.dev>
In-Reply-To: <146610.patch.6f70a225f4ca@nixpkgs.nixlore.dev>
References: <146610@nixpkgs.nixlore.dev> <146610.patch.6f70a225f4ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146610#discussion_r753162037
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/keen4/builder.sh b/pkgs/games/keen4/builder.sh
> @@ -1,10 +1,15 @@
> -source $stdenv/setup

builder.sh is really deprecated and very out of date. Instead of improving the bash here it would be a better idea to convert it to phases to bring it up to today standards.
