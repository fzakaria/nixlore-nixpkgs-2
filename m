From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: use udev to wait for interfaces
Date: Wed, 23 Jun 2021 19:52:11 +0000
Message-ID: <127595.c867114367@nixpkgs.nixlore.dev>
In-Reply-To: <127595@nixpkgs.nixlore.dev>
References: <127595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127595#issuecomment-867114367
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't we just add `After=` and possibly `BindsTo` for the `.device` unit (e.g. `sys-subsystem-net-devices-wlp8s0.device`) that is managed by wpa_supplicant?
