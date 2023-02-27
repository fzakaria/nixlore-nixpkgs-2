From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.buildPython*: allow overriding of the stdenv
Date: Mon, 27 Feb 2023 09:59:40 +0000
Message-ID: <173411.c1446033809@nixpkgs.nixlore.dev>
In-Reply-To: <173411@nixpkgs.nixlore.dev>
References: <173411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173411#issuecomment-1446033809
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect this change would allow for a cleaner solution to https://github.com/NixOS/nixpkgs/issues/217913 https://github.com/NixOS/nixpkgs/issues/217878 https://github.com/NixOS/nixpkgs/pull/218265, where CUDA dictates the choice of a toolchain for building downstream (python) packages
