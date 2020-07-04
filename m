From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix 2.3.6 fails to build on darwin blocking nixpkgs-unstable
Date: Sat, 04 Jul 2020 17:19:59 +0000
Message-ID: <91091.c653791002@nixpkgs.nixlore.dev>
In-Reply-To: <91091@nixpkgs.nixlore.dev>
References: <91091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91091#issuecomment-653791002
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way it will keep re-appearing randomly on Hydra (now happened on `staging-next`).  As it doesn't seem likely to be fixed soon or important, shall we disable this particular test on darwin?
