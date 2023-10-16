From: "RohanHart" <RohanHart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-workspaces: 4.6.0.4187 -> 2023.0.4395
Date: Mon, 16 Oct 2023 02:01:26 +0000
Message-ID: <251976.c1763612335@nixpkgs.nixlore.dev>
In-Reply-To: <251976@nixpkgs.nixlore.dev>
References: <251976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251976#issuecomment-1763612335
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I looked in the files for jbigkit and we don't have a .so file there. It doesn't work with the libjbig.a file that is present. I'm not sure how to make this software work on the new version.

Debian patch the Makefile to enable building the shared object https://sources.debian.org/src/jbigkit/2.1-6.1/debian/patches/improve-upstream-Makefiles.diff
