From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] powerdns-admin: init at 0.2.3
Date: Fri, 19 Feb 2021 12:36:05 +0000
Message-ID: <109841.c782048357@nixpkgs.nixlore.dev>
In-Reply-To: <109841@nixpkgs.nixlore.dev>
References: <109841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109841#issuecomment-782048357
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, force-pushed with the requested changes. For xmlsec, I agree it's a little messy, but I'm not entirely sure how to get it to compile without having the native packages pulled in (both `pkgs.pkg-config` as well as `pythonPackages.pkgconfig` are required in my testing).

Probably the package is using pkg-config somewhere directly instead of through pkgconfig. Should not be a blocker.
