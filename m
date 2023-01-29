From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] imagemagick: 7.1.0-57 -> 7.1.0-60
Date: Sun, 29 Jan 2023 20:41:35 +0000
Message-ID: <212205.c1407764662@nixpkgs.nixlore.dev>
In-Reply-To: <212205@nixpkgs.nixlore.dev>
References: <212205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212205#issuecomment-1407764662
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda have you tried checking with the ImageMagick project? I have checked your PR, and I see that one image is not generated correctly (the TGA one, at least on my macOS Monterey). But I struggled to debug the issue. At the moment I wouldn't necessarily blame nixpkgs for this.

(There is also a fontconfig error that is actually due to packaging, but it is not important and does not cause the tests to fail anyway.)
