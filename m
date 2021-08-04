From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage on macOS requires NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM
Date: Wed, 04 Aug 2021 09:27:25 +0000
Message-ID: <132616.c892508426@nixpkgs.nixlore.dev>
In-Reply-To: <132616@nixpkgs.nixlore.dev>
References: <132616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132616#issuecomment-892508426
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix is as simple as you suggest. I don't expect any problems with #132640.

Some users already do what you're doing but with `buildLayeredImage`.
