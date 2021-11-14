From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: disable kernel compatibility checks
Date: Sun, 14 Nov 2021 10:07:24 +0000
Message-ID: <145485.c968260927@nixpkgs.nixlore.dev>
In-Reply-To: <145485@nixpkgs.nixlore.dev>
References: <145485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145485#issuecomment-968260927
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Idk, `linuxPackages.zfs.override { disableCompatibilityCheck = true; }` for instance?

Where should this go inside `configuration.nix` then? This requires a rather complicated overlay, plus it will probably trigger a rebuild.
