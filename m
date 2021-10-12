From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pybind11: 2.7.1 -> 2.8.0
Date: Tue, 12 Oct 2021 19:52:40 +0000
Message-ID: <140831.c941393736@nixpkgs.nixlore.dev>
In-Reply-To: <140831@nixpkgs.nixlore.dev>
References: <140831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140831#issuecomment-941393736
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get that for normal python packages, but pybind11 is a buildtime-only dep (and not really a package anyway, it's just headers). We could do `pybind11' = pybind11.overrideAtrrs (_: { src = ... })` inside of pikepdf and the rest of the python packages would be none the wiser.
