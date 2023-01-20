From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson-1.0.0 is out (mesa 23.0.0-rcX needs it)
Date: Fri, 20 Jan 2023 23:10:55 +0000
Message-ID: <211842.c1399058309@nixpkgs.nixlore.dev>
In-Reply-To: <211842@nixpkgs.nixlore.dev>
References: <211842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211842#issuecomment-1399058309
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reference for mesa: https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/19778

without that patch the mesa-23 RC does not build (missing valgrind.h), with the patch, meson whines that its too old of a release.
