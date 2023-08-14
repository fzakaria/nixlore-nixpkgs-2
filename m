From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker fails to run containers
Date: Mon, 14 Aug 2023 14:42:51 +0000
Message-ID: <244159.c1677453826@nixpkgs.nixlore.dev>
In-Reply-To: <244159@nixpkgs.nixlore.dev>
References: <244159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244159#issuecomment-1677453826
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It appears `buildx` is still affected by this.

Same here using https://releases.nixos.org/nixos/23.05-small/nixos-23.05.2799.771b86d407c5,  released on 2023-08-14 06:44:13

It is not clear to me if the fix should come from docker/buildx ?

`docker build` does work. Only `docker buildx build` exposes the issue
