From: "alexprivalov" <alexprivalov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] twingate client: 1.0.60 -> 1.0.83
Date: Tue, 25 Jul 2023 10:29:05 +0000
Message-ID: <244164.c1649558605@nixpkgs.nixlore.dev>
In-Reply-To: <244164@nixpkgs.nixlore.dev>
References: <244164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244164#issuecomment-1649558605
X-GitHub-Login: alexprivalov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is something I find to be very weird...
> 
> ```
> /nix/store/fzy88hs1y81jfn55ffrh23hch2443zqz-twingate-1.0.83+88994
> [kranzes@pongo ~/devel/nixpkgs]$ (twingate) ./result/bin/twingate --version
> Twingate 1.0.60.47219 | 0.130.0
> [kranzes@pongo ~/devel/nixpkgs]$ (twingate) ./result/bin/twingated --version
> 1.0.83+88917
> ```
> 
> With the current version in nixpkgs the `twingate` and `twingated` versions do match.

@Kranzes Could you please describe how did you get into this situation? 'cause I cann't reproduce
