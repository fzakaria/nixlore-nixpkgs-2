From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Tue, 22 Feb 2022 20:38:38 +0000
Message-ID: <161003.c1048191910@nixpkgs.nixlore.dev>
In-Reply-To: <161003@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#issuecomment-1048191910
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other things I have learned:

* `CFBundleIconFiles` will squircle the icons no matter their format (PNG or `.icns`).
* `CFBundleIconFile` will also squircle the icon if it’s a PNG. `.icns` will render the full icon as expected.
