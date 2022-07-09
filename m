From: "hax404" <hax404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 250.4 -> 251.3
Date: Sat, 09 Jul 2022 22:24:37 +0000
Message-ID: <179681.c1179615141@nixpkgs.nixlore.dev>
In-Reply-To: <179681@nixpkgs.nixlore.dev>
References: <179681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179681#issuecomment-1179615141
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > @Mic92 may I ask you about small favour? Is it possible to wait a bit to jump to v251.3? Why? To include [systemd/systemd#23859](https://github.com/systemd/systemd/pull/23859) which with #179582 and this one allows to make detection of parallel guest works out of the box in the installer.
> > 
> > 
> > sure. This needs to be tested before anyway.
> 
> I'm testing it for a week and it works well :) Anyway, I'm installing it via overlay as described inside #179582

Thank you for the hint how to test it. I am using this systemd version to work around https://github.com/systemd/systemd/issues/23197 on NixOS 22.05.
