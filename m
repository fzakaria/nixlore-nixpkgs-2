From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spacenav module does not work in Blender
Date: Fri, 13 Oct 2023 01:21:44 +0000
Message-ID: <230295.c1760624681@nixpkgs.nixlore.dev>
In-Reply-To: <230295@nixpkgs.nixlore.dev>
References: <230295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230295#issuecomment-1760624681
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like spacenavd is supposed to run on a system level, instead of a user unit like @Sohalt outlined?

https://github.com/NixOS/nixpkgs/blob/ee176b5fbb680864dcf80f9ca3f6f134d81331d8/nixos/modules/services/hardware/spacenavd.nix#L16

see https://github.com/FreeSpacenav/spacenavd#running-spacenavd

> Spacenavd is designed to run during startup as a system daemon.

and https://github.com/FreeSpacenav/spacenavd/issues/88#issuecomment-1687021487

> spacenavd is a daemon, which is supposed to run as root.
> spacenavd being a daemon, is started by init before X has even started.
