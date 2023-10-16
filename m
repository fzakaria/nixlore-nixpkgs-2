From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indent: 2.2.12 -> 2.2.13, add patches for CVE-2023-40305
Date: Mon, 16 Oct 2023 13:05:20 +0000
Message-ID: <256880.c1764445675@nixpkgs.nixlore.dev>
In-Reply-To: <256880@nixpkgs.nixlore.dev>
References: <256880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256880#issuecomment-1764445675
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests regressed on aarch64-darwin (two attempts now):
https://hydra.nixos.org/build/238402143/nixlog/2/tail
It succeeded on x86_64-{darwin,linux} though.
