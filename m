From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] keen4: Fix ShellCheck lints
Date: Fri, 19 Nov 2021 21:44:02 +0000
Message-ID: <146610.rc753550399@nixpkgs.nixlore.dev>
In-Reply-To: <146610.rc753162037@nixpkgs.nixlore.dev>
References: <146610@nixpkgs.nixlore.dev> <146610.rc753162037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146610#discussion_r753550399
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/keen4/builder.sh b/pkgs/games/keen4/builder.sh
> @@ -1,10 +1,15 @@
> -source $stdenv/setup

I've already spent the time to improve the current implementation, though. This change shouldn't make it any harder to convert to phases.
