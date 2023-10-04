From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Wed, 04 Oct 2023 23:53:02 +0000
Message-ID: <216245.c1747807150@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1747807150
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey I think there should be some kind of warning when tweaking around with the kernel modules and when having howdy enabled! Notebly, I was trying to make OBS's Virtual Camera feature function and had accidentally included `kernelModules = [ "v4l2loopback" ];` and this seems to completely break howdy. It makes Howdy not be able to read the camera path (however the [recommended way from the Nix Wiki](https://nixos.wiki/wiki/OBS_Studio) doesn't break it).
