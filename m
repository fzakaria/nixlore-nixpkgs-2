From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 246 -> 246.4
Date: Fri, 11 Sep 2020 20:20:16 +0000
Message-ID: <97658.c691294244@nixpkgs.nixlore.dev>
In-Reply-To: <97658@nixpkgs.nixlore.dev>
References: <97658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97658#issuecomment-691294244
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mohe2015 Thanks for asking!

I'd essentially be a `nixos-rebuild switch -I nixpkgs=/path/to/this/checkout`.

Unfortunately, there's no hydra jobset, so you'd need to build everything by yourself.
