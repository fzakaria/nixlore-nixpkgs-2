From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware is really big
Date: Sat, 04 Dec 2021 13:32:12 +0000
Message-ID: <148197.c986027908@nixpkgs.nixlore.dev>
In-Reply-To: <148197@nixpkgs.nixlore.dev>
References: <148197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148197#issuecomment-986027908
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With FOD the impact on disk size doesn't depend on `nix.autoOptimiseStore = true;` (i.e. FOD helps with disk size in default settings)   EDIT: assuming you don't GC everything aggressively.
