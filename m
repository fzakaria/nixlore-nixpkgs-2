From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gcc: use standard builder instead of custom builder.sh
Date: Thu, 13 Jul 2023 02:46:30 +0000
Message-ID: <237856.c1633466188@nixpkgs.nixlore.dev>
In-Reply-To: <237856@nixpkgs.nixlore.dev>
References: <237856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237856#issuecomment-1633466188
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building:

- [x] `gcc48 gcc49 gcc6 gcc7 gcc8 gcc9 gcc10 gcc11 gcc12 gcc13`
- [x] `[instantiate-constitutents](https://github.com/NixOS/nixpkgs/pull/221540) nixpkgs/nixos/release-small.nix tested`
  - `[33/1845/3412 built]`
    - I :heart: my new build farm
  - Note: only one failure, `perlPackages.LibXML`, due to https://github.com/NixOS/nixpkgs/issues/243214 -- unfortunately this prevented any of the nixos VM tests from running.  I am bisecting.
