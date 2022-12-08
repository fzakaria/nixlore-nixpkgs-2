From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ligo: 0.55.0 -> 0.58.0
Date: Thu, 08 Dec 2022 13:50:16 +0000
Message-ID: <205005.c1342767685@nixpkgs.nixlore.dev>
In-Reply-To: <205005@nixpkgs.nixlore.dev>
References: <205005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205005#issuecomment-1342767685
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix run github:ulrikstrid/nixpkgs/ligo--0_57#ligo -- --help` works on my m1.
Also tested on a `aarch64-linux` and can confirm that it doesn't work there.

So should `platforms = [ "x86_64-linux" "aarch64-darwin" ];` be a good change?

The failure on `x86_64-darwin` is actually in `ocamlPackages.class_group_vdf`, should that be marked broken instead?

@SuperSandro2000
