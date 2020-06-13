From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sat, 13 Jun 2020 12:52:43 +0000
Message-ID: <89572.c643619699@nixpkgs.nixlore.dev>
In-Reply-To: <89572@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#issuecomment-643619699
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, before merging that, I'd like to add configuration checking at build time.

Argh it seems unbound wants its chroot directory to exist when checking the configuration. Is there a way to create, for instance, `/var/lib/unbound/` when using `pkgs.runCommandNoCC`?
