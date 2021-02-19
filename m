From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Fri, 19 Feb 2021 12:33:47 +0000
Message-ID: <110615.c782047319@nixpkgs.nixlore.dev>
In-Reply-To: <110615@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#issuecomment-782047319
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is "pkgs.master" on your config? I don't have this attribute on my local config (according to `nix repl`). Could it be pointing to an old package set? I think you're using the new module but "pkgs.master.pipewire" is an old package. Try just removing the `package = ...` line?
