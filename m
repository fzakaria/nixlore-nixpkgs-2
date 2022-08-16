From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: build with Python 3.9
Date: Tue, 16 Aug 2022 01:57:13 +0000
Message-ID: <182858.c1216056701@nixpkgs.nixlore.dev>
In-Reply-To: <182858@nixpkgs.nixlore.dev>
References: <182858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182858#issuecomment-1216056701
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also consider setting `anki = python39Packages.callPackage ...` in `pkgs/top-level/all-packages.nix` for now.
