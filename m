From: "dysinger" <dysinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-tools.buildImage contents attribute is assumed to be a string
Date: Mon, 27 Jun 2022 20:08:46 +0000
Message-ID: <179371.c1167831437@nixpkgs.nixlore.dev>
In-Reply-To: <179371@nixpkgs.nixlore.dev>
References: <179371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179371#issuecomment-1167831437
X-GitHub-Login: dysinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: cannot coerce a list to a string

       at /nix/store/2s21y4gzjf8r5h7b4c6ilcf8yva06abn-nixpkgs-src/pkgs/build-support/docker/default.nix:423:49:

          422|         echo "Adding contents..."
          423|         for item in ${escapeShellArgs (map (c: "${c}") (toList contents))}; do
             |                                                 ^
          424|           echo "Adding $item..."
(use '--show-trace' to show detailed location information)
```
