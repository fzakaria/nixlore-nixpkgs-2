From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] licenses: add mplus, yasashisa-gothic: init at 0-unstable-2014-03-13
Date: Sat, 10 Feb 2024 21:42:59 +0000
Message-ID: <259421.c1937201857@nixpkgs.nixlore.dev>
In-Reply-To: <259421@nixpkgs.nixlore.dev>
References: <259421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259421#issuecomment-1937201857
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drafting this for now. The original zip was created on a windows machine using [`CP932`](https://en.wikipedia.org/wiki/Code_page_932_(Microsoft_Windows)), but the unpacking it as UTF-8 is so broken that it needs to be reconverted back before it's unpacked. This needs to be done file by file, so the conversion magic would need to be embedded into the tool. We do have such a tool, [`runzip`](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/tools/archivers/runzip/default.nix), but it appears to be slightly broken.
