From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dask-yarn: init at 0.9
Date: Mon, 18 Apr 2022 08:44:48 +0000
Message-ID: <165226.c1101227570@nixpkgs.nixlore.dev>
In-Reply-To: <165226@nixpkgs.nixlore.dev>
References: <165226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165226#issuecomment-1101227570
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason setuptoolsCheck worked but pytest didn't is that setuptools was not actually running any tests. Many of the tests in skein require network connectivity to work. I've disabled those tests and only left tests that can be done offline.
