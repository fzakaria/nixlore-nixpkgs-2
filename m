From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pybind11: 2.7.1 -> 2.8.0
Date: Tue, 12 Oct 2021 19:40:42 +0000
Message-ID: <140831.c941369794@nixpkgs.nixlore.dev>
In-Reply-To: <140831@nixpkgs.nixlore.dev>
References: <140831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140831#issuecomment-941369794
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are not doing overrides within pythonPackages, only for pythonApplications, so I think reverting to 2.7.1 would be the correct move until we hit 21.11 unless someone finds the culprit.
