From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gollum: 5.2.1 -> 5.2.3
Date: Fri, 20 May 2022 12:47:46 +0000
Message-ID: <171053.r980056098@nixpkgs.nixlore.dev>
In-Reply-To: <171053@nixpkgs.nixlore.dev>
References: <171053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171053#pullrequestreview-980056098
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the effort! I'd love to finally bump Gollum to 5.2.3.

Currently I'm getting an eval error:

```
$ nix build .#gollum
error: anonymous function at /nix/store/djh21rax12wzkawrrc53x4291bf9ijxq-source/pkgs/development/ruby-modules/bundler-app/default.nix:12:1 called with unexpected argument 'version'

       at /nix/store/djh21rax12wzkawrrc53x4291bf9ijxq-source/pkgs/applications/misc/gollum/default.nix:4:1:

            3|
            4| bundlerApp rec {
             | ^
            5|   pname = "gollum";

```
