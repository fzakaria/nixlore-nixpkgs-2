From: "puzzelpunk" <puzzelpunk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Tue, 18 Oct 2022 22:09:44 +0000
Message-ID: <153072.c1283064500@nixpkgs.nixlore.dev>
In-Reply-To: <153072@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#issuecomment-1283064500
X-GitHub-Login: puzzelpunk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, how can I help test this? I think I've found [how to try a PR](https://discourse.nixos.org/t/how-to-try-a-pr/15410/5). Can I use nomachine with Cinnamon? What config options are there? Sorry, I'm really new to NixOS, was looking ways to get remote desktop working, and I have used nomachine a couple of years ago - was impressed with its speed. Thanks.

I’m not sure if this is the best way but I manually added the module to my nix files and then imported the package as an overlay https://github.com/computercam/_unixconf_nix/tree/master/config/modules/nixos/service-nomachine


I’ve found it works best with lightdm and xfce but lightdm and cinnamon will probably also work.
