From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Allow setting the transient hostname via DHCP
Date: Fri, 10 Jul 2020 22:12:11 +0000
Message-ID: <91232.c656916392@nixpkgs.nixlore.dev>
In-Reply-To: <91232@nixpkgs.nixlore.dev>
References: <91232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91232#issuecomment-656916392
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a regression test to `nixos/tests/systemd.nix`, and things look good.

Couldn't yet test with a `UseHostname=yes` in networkd, or NetworkManagers setting of transient hostnames, but as they should go via the same dbus interface as `hostnamectl`, this should be fine. :+1:
