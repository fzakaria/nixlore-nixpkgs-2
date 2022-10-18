From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: now uses nixpkgs.hostPlatform
Date: Tue, 18 Oct 2022 09:13:51 +0000
Message-ID: <195681.c1282070683@nixpkgs.nixlore.dev>
In-Reply-To: <195681@nixpkgs.nixlore.dev>
References: <195681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195681#issuecomment-1282070683
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed it so that non-hostPlatform configurations don't see any change yet.

@ofborg test containers-bridge
@ofborg test containers-custom-pkgs
@ofborg test containers-ephemeral
@ofborg test containers-extra_veth
@ofborg test containers-hosts
@ofborg test containers-imperative
@ofborg test containers-ip
@ofborg test containers-macvlans
@ofborg test containers-names
@ofborg test containers-nested
@ofborg test containers-physical_interfaces
@ofborg test containers-portforward
@ofborg test containers-reloadable
@ofborg test containers-restart_networking
@ofborg test containers-tmpfs
