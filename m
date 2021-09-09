From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ares: 1.17.1 -> 1.17.2
Date: Thu, 09 Sep 2021 10:17:46 +0000
Message-ID: <133375.c915955334@nixpkgs.nixlore.dev>
In-Reply-To: <133375@nixpkgs.nixlore.dev>
References: <133375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133375#issuecomment-915955334
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchurlBoot` was broken with current Nix: https://github.com/NixOS/nix/pull/5224

Breakage on Hydra: https://hydra.nixos.org/eval/1702813
