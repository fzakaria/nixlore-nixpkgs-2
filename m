From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add JPEG XL support
Date: Sat, 04 Feb 2023 20:02:51 +0000
Message-ID: <214520.r1284110626@nixpkgs.nixlore.dev>
In-Reply-To: <214520@nixpkgs.nixlore.dev>
References: <214520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214520#pullrequestreview-1284110626
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

With this change, there's `lib/qt-5.15.8/plugins/imageformats/kimg_jxl.so` and `share/kservices5/qimageioplugins/jxl.desktop` in `libsForQt5.kimageformats`, which isn't there without it, so this most likely works.

Ideally someone would actually use this to open a jpgxl file with it to verify, but if nobody is up for doing that, IMO we can merge this as is.

Reviewed-by: ajs124 <ajs124@users.noreply.github.com>
