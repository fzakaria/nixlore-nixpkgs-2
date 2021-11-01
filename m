From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/systemd-boot: Fix installed version regexp
Date: Mon, 01 Nov 2021 07:10:20 +0000
Message-ID: <140046.c955987693@nixpkgs.nixlore.dev>
In-Reply-To: <140046@nixpkgs.nixlore.dev>
References: <140046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140046#issuecomment-955987693
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The change works +1. Working systemd-boot post ~248 exposes some users to [systemd/systemd#19191](https://github.com/systemd/systemd/issues/19191) (see #143847). The? documented way to rollback the bootloader is also broken #144007.

Should we patch our systemd with https://github.com/systemd/systemd/commit/e98d271e57f3d0356e444b6ea2d48836ee2769b0 before merging this?
