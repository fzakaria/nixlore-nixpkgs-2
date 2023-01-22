From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix ocaml packages.megam
Date: Sun, 22 Jan 2023 14:40:35 +0000
Message-ID: <212039.c1399507287@nixpkgs.nixlore.dev>
In-Reply-To: <212039@nixpkgs.nixlore.dev>
References: <212039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212039#issuecomment-1399507287
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding the first commit: does the behavior of the `megam` binary depends on the version of OCaml that is used for building it? If not, then please leave the `mega` attribute out of the `ocamlPackages` set.

Does `patdiff` depends on ocaml version ?

https://github.com/NixOS/nixpkgs/blob/c217c7a2149e3b1ccc83ebb9d62e01cddf869c44/pkgs/top-level/all-packages.nix#L5250
