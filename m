From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpcap: 1.10.1 -> 1.10.3
Date: Sun, 05 Mar 2023 17:07:19 +0000
Message-ID: <219609.c1455147859@nixpkgs.nixlore.dev>
In-Reply-To: <219609@nixpkgs.nixlore.dev>
References: <219609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219609#issuecomment-1455147859
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error: undefined variable 'PyChromecast'
> 
>        at /home/gabriel/.cache/nixpkgs-review/pr-219609-2/nixpkgs/pkgs/applications/graphics/displaycal/default.nix:32:5:
> 
>            31|     distro
>            32|     PyChromecast
>              |     ^

That is probably unrelated to `libpcap` update and an effect of merged `displaycal` after `PyChromecast` deprecation. Proposed https://github.com/NixOS/nixpkgs/pull/219708
