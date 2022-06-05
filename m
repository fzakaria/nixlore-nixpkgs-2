From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: Typecheck TestScript
Date: Sun, 05 Jun 2022 06:28:26 +0000
Message-ID: <171280.c1146750555@nixpkgs.nixlore.dev>
In-Reply-To: <171280@nixpkgs.nixlore.dev>
References: <171280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171280#issuecomment-1146750555
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aaand apparently many other tests broke because of this, some of them blocking the `nixos-unstable` channel: https://hydra.nixos.org/eval/1765492#tabs-now-fail
