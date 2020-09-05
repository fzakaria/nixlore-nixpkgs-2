From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: add libxkbcommon+wayland for ozone/wayland
Date: Sat, 05 Sep 2020 20:54:30 +0000
Message-ID: <97201.c687661965@nixpkgs.nixlore.dev>
In-Reply-To: <97201@nixpkgs.nixlore.dev>
References: <97201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97201#issuecomment-687661965
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say it depends on upstream - if there's a somewhat (still) supported way to build chromoum without ozone, we could put it behind the `useOzone` flag (but invert the default to match upstream). If that's currently not supported. I'd be fine with just removing the option entirely, and always building with `libxkbcommon/wayland`.
