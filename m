From: "ol-iver" <ol-iver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 2020.12.1 -> 2020.12.2
Date: Sun, 03 Jan 2021 15:01:36 +0000
Message-ID: <107975.c753630345@nixpkgs.nixlore.dev>
In-Reply-To: <107975@nixpkgs.nixlore.dev>
References: <107975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107975#issuecomment-753630345
X-GitHub-Login: ol-iver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> 
> > `denonavr` doesn't build with Python 3.9 but builds with older Pythons. Looks like an upstream issue, should we report it and disable the build of `denonavr` on Python 3.9 thinking ?
> 
> Thanks, reported in [scarface-4711/denonavr#179](https://github.com/scarface-4711/denonavr/issues/179).

Fixed, please use `denonavr==0.9.10`
