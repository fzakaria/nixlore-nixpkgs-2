From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libchamplain cleanups
Date: Sat, 21 Jan 2023 03:35:12 +0000
Message-ID: <211764.c1399166457@nixpkgs.nixlore.dev>
In-Reply-To: <211764@nixpkgs.nixlore.dev>
References: <211764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211764#issuecomment-1399166457
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it is possible to just keep the libsoup3 build for libchamplain, the only app I am not sure is gthumb, we are building it with `-Dlibchamplain=true` but it also depends on libsoup2. It seems to build and launch, I guess I need some way to properly test the map view extension
