From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311.pkgs.pyvo: backport Python 3.11 support
Date: Tue, 14 Feb 2023 08:40:48 +0000
Message-ID: <216178.c1429335654@nixpkgs.nixlore.dev>
In-Reply-To: <216178@nixpkgs.nixlore.dev>
References: <216178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216178#issuecomment-1429335654
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python311Packages.astroquery` fails to build on Python 3.11 for the same reason (import of the deprecated `cgi` module).
