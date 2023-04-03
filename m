From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: Replace MRAN with Posit
Date: Mon, 03 Apr 2023 04:55:50 +0000
Message-ID: <219275.c1493658775@nixpkgs.nixlore.dev>
In-Reply-To: <219275@nixpkgs.nixlore.dev>
References: <219275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219275#issuecomment-1493658775
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your noted line is the modification. While we could unpack the tarball
and compute the hash after patching DESCRIPTION this is not a good way
to go. We could use the official CRAN mirrors instead of POSIT.
