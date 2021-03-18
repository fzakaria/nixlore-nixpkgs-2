From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: unset Qt env variables to fix dialog boxes
Date: Thu, 18 Mar 2021 17:37:08 +0000
Message-ID: <116355.c802152091@nixpkgs.nixlore.dev>
In-Reply-To: <116355@nixpkgs.nixlore.dev>
References: <116355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116355#issuecomment-802152091
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92

Thanks for merging!

[Mic92](https://github.com/NixOS/nixpkgs/pull/116355#issuecomment-799663701):
> I think this is safe for backporting. Please ping me again when this has hit the nixpkgs unstable channels.

This is now part of `nixos-unstable` channel https://hydra.nixos.org/build/139121498 .

Re backporting: I tested this pull request's changes in NixOS 20.09 in Plasma5 desktop environment, without problems (participants list shows up, audio and video working)
