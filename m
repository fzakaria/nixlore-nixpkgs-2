From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.matplotlib: 3.4.3 -> 3.5.0
Date: Wed, 17 Nov 2021 09:17:14 +0000
Message-ID: <146326.c971385750@nixpkgs.nixlore.dev>
In-Reply-To: <146326@nixpkgs.nixlore.dev>
References: <146326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146326#issuecomment-971385750
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This won't build, the build system got changed again, so matplotlib-specific options in `setup.cfg` need to be in `mplsetup.cfg` now.
