From: "mtoohey31" <mtoohey31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression on master: a 'i686-linux' with features {} is required to build ..., but I am a 'x86_64-linux'
Date: Wed, 01 Jun 2022 01:49:22 +0000
Message-ID: <168192.c1143028424@nixpkgs.nixlore.dev>
In-Reply-To: <168192@nixpkgs.nixlore.dev>
References: <168192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168192#issuecomment-1143028424
X-GitHub-Login: mtoohey31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into this issue on the latest `nixos-unstable`, specifically with `libva-minimal-1.8.3`. Should I provide the details here, or should I open a new issue? I'm running a bisect now, but it'll take a while to pinpoint the problem commit as my configuration requires kernel patches.
