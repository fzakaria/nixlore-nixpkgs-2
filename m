From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtwebkit: Mark known vulnerable
Date: Sun, 08 Jan 2023 09:58:06 +0000
Message-ID: <201028.c1374783224@nixpkgs.nixlore.dev>
In-Reply-To: <201028@nixpkgs.nixlore.dev>
References: <201028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201028#issuecomment-1374783224
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm beaten by this bug when I put `full`, but `qtbase` is not enough to build the package (errors about `UiTools`). Is there a `full`-like package that only contains packages that build?

Edit: I ended up adding `qttools`, discovered using nix-locate. But still interested to here about a `full` that only contains valid packages.
