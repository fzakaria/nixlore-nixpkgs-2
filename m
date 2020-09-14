From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.bcrypt: use 3.1.x for python older than 3.6
Date: Mon, 14 Sep 2020 22:34:13 +0000
Message-ID: <97996.c692349090@nixpkgs.nixlore.dev>
In-Reply-To: <97996@nixpkgs.nixlore.dev>
References: <97996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97996#issuecomment-692349090
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are many modules defined this way in pkgs/top-level/python-packages.nix, at least the first 4 I looked at result from the same upstream dropping of old python version, this doesn't seem too atypical.
