From: "flexagoon" <flexagoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] synergy: 1.13.1.41 -> 1.14.1.32
Date: Fri, 29 Oct 2021 19:20:30 +0000
Message-ID: <143683.r793365768@nixpkgs.nixlore.dev>
In-Reply-To: <143683@nixpkgs.nixlore.dev>
References: <143683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143683#pullrequestreview-793365768
X-GitHub-Login: flexagoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [ ] package build on x86_64-linux
- [ ] executables tested on x86_64-linux
- [ ] all depending packages build
- [ ] fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

##### Comments

##### Issues
Package doesn't build and doesn't match CONTRIBUTING.md

##### How to fix
 - Please change your commit message to match the PR name (`synergy: 1.13.1.41 -> 1.14.1.32`).
 - Change the sha256 hash, as I specified in the review below
 - In the first line of `default.nix`, inside of the curly brackets, add `pkg-config`, `gdk-pixbuf` and `libnotify`, separated by commas.
 - Add `pkg-config` to nativeBuildInputs.
 - Add `gdk-pixbuf` and `libnotify` to buildInputs.

You can try to do this by yourself if you want some practice with nix, but if you feel like it's too hard for you, just tell me and I'll open my own pull request.
