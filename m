From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile 0.14.7
Date: Thu, 15 Dec 2022 20:28:10 +0000
Message-ID: <206284.c1353669155@nixpkgs.nixlore.dev>
In-Reply-To: <206284@nixpkgs.nixlore.dev>
References: <206284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206284#issuecomment-1353669155
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of a sudden the build requires `bsdtar`, and now it fails (see [ofborg's build trial](https://logs.nix.ci/?key=nixos/nixpkgs.206284&attempt_id=abc3d8e1-5c6b-4a0c-8b0b-9baba102cb82)). Reading the changelog I think this regression wasn't intentional..
