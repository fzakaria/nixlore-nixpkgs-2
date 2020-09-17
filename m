From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: add libxkbcommon+wayland for ozone/wayland
Date: Thu, 17 Sep 2020 22:43:06 +0000
Message-ID: <97201.c694538708@nixpkgs.nixlore.dev>
In-Reply-To: <97201@nixpkgs.nixlore.dev>
References: <97201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97201#issuecomment-694538708
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I finally figured out that I was testing this wrong, it looks like you need to do this:
`google-chrome-unstable --enable-features=UseOzonePlatform --ozone-platform=wayland`. aaaand it doesn't work for me. (note, I bumped chromium's upstream-info locally)
