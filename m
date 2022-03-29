From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: add `wait-online` options
Date: Tue, 29 Mar 2022 14:21:01 +0000
Message-ID: <166142.r924710930@nixpkgs.nixlore.dev>
In-Reply-To: <166142@nixpkgs.nixlore.dev>
References: <166142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166142#pullrequestreview-924710930
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is fine.

At least the `--any` part might be useful, in case networkd is used for multiple interfaces, where only one of them being online is sufficient.

As for explicitly specifying a list of interfaces, I personally mark interfaces managed otherwise, or not managed at all as unmanaged for networkd, instead of setting that, but I can understand people just might want to explicitly hardcode a list.
