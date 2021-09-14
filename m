From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: Add module for opensnitch
Date: Tue, 14 Sep 2021 10:11:48 +0000
Message-ID: <132319.c919011573@nixpkgs.nixlore.dev>
In-Reply-To: <132319@nixpkgs.nixlore.dev>
References: <132319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132319#issuecomment-919011573
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reworked this PR and module which now simply enables the opensnitch systemd service. Depends [on including systemd unit files in opensnitch package](https://github.com/NixOS/nixpkgs/pull/137679).
