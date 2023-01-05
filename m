From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Thu, 05 Jan 2023 21:50:53 +0000
Message-ID: <160923.c1372822668@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-1372822668
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a temporary workaround for my system, I'm using [`flatpak-xdg-utils`](https://github.com/flatpak/flatpak-xdg-utils), which provides its own `xdg-open` that works with `file://`.

<https://github.com/huantianad/nixos-config/commit/147cb7e91d75d4764eb031875b8e527e1927be21> the main annoyance here is that it causes a rebuild of a bunch of applications that I don't want to build locally (like chromium) 😅
