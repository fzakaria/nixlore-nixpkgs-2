From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale doesn't work when cross-compiled (for armv6/raspi0)
Date: Sat, 30 Jan 2021 03:57:56 +0000
Message-ID: <111251.c770152072@nixpkgs.nixlore.dev>
In-Reply-To: <111251@nixpkgs.nixlore.dev>
References: <111251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111251#issuecomment-770152072
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What does `file /nix/store/z13kx5i55z15jr4l71hmrrp2h3nrsayz-tailscale-1.4.0-armv6l-unknown-linux-gnueabihf/bin/tailscaled` say? Curious what kind of format it ends up with, e.g. whether we're building for the wrong ARM variant.

Preposterously, I don't have an rpi to reproduce, so my ability to debug hands on is going to be limited.
