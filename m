From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: update hardening settings
Date: Tue, 11 May 2021 17:32:34 +0000
Message-ID: <121222.c838878186@nixpkgs.nixlore.dev>
In-Reply-To: <121222@nixpkgs.nixlore.dev>
References: <121222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121222#issuecomment-838878186
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only a comment, and this call here is dead code?
> 
> https://github.com/nginx/nginx/blob/a64190933e06758d50eea926e6a55974645096fd/src/os/unix/ngx_posix_init.c#L124

I do not know.

There is an variant to try to collect all system filters - [Securing systemd services with seccomp profiles](https://prefetch.net/blog/2017/11/27/securing-systemd-services-with-seccomp-profiles/)

Needed add this script - https://github.com/Matty9191/misc-shell-scripts/blob/master/create-seccomp-profile
