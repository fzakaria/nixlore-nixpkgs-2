From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] locate-dominating-file: init 0.0.1
Date: Fri, 13 Jan 2023 02:11:22 +0000
Message-ID: <210256.c1381224662@nixpkgs.nixlore.dev>
In-Reply-To: <210256@nixpkgs.nixlore.dev>
References: <210256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210256#issuecomment-1381224662
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know if there is an elegant way to use that file instead? I'm guessing not, as the only way I see to make it work is that we do an `import from derivation`, and that probably is a _nono_.

No. The "elegant way" to reuse them it is flake+overlay.

(You can look at https://github.com/nix-community/nixpkgs-wayland and https://github.com/nix-community/emacs-overlay as examples).

In the Nixpkgs monorepo we just ignore these extra Nix files that came from the upstream project. For us, they have more or less the same significance of a, say, a Makefile or a gitignore.

Certainly a well-written Nix file can be "copy-pasted", but this is not a rule.
