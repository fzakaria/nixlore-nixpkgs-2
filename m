From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv/generic/setup.sh: enable parallel installs for parallel builds
Date: Fri, 24 Feb 2023 14:37:28 +0000
Message-ID: <217568.rc1117098992@nixpkgs.nixlore.dev>
In-Reply-To: <217568.patch.69cf5181c31c@nixpkgs.nixlore.dev>
References: <217568@nixpkgs.nixlore.dev> <217568.patch.69cf5181c31c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217568#discussion_r1117098992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/builder.sh b/pkgs/servers/x11/xorg/builder.sh
> @@ -37,5 +37,6 @@ fi

totally unrelated to this PR but I wouldn't mind if someone could remove this legacy builder script and put the content into mkDerivation like normally.
