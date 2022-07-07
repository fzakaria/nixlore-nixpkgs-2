From: "catap" <catap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 250.4 -> 251.3
Date: Thu, 07 Jul 2022 09:49:26 +0000
Message-ID: <179681.c1177330897@nixpkgs.nixlore.dev>
In-Reply-To: <179681@nixpkgs.nixlore.dev>
References: <179681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179681#issuecomment-1177330897
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @Mic92 may I ask you about small favour? Is it possible to wait a bit to jump to v251.3? Why? To include [systemd/systemd#23859](https://github.com/systemd/systemd/pull/23859) which with #179582 and this one allows to make detection of parallel guest works out of the box in the installer.
> 
> sure. This needs to be tested before anyway.

I'm testing it for a week and it works well :) Anyway, I'm installing it via overlay as described inside https://github.com/NixOS/nixpkgs/pull/179582
