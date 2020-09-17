From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts: use poetry2nix for python build dependencies
Date: Thu, 17 Sep 2020 18:05:35 +0000
Message-ID: <96706.c694405959@nixpkgs.nixlore.dev>
In-Reply-To: <96706@nixpkgs.nixlore.dev>
References: <96706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96706#issuecomment-694405959
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t think tests for library dependencies are particularly relevant to the build tool. We should move towards a poetry-based approach for python-built binaries somewhat soon imho, since the maintenance effort for pythonPackages is immense. But I don’t have a big horse in the game.
