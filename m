From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prosody: support mod_http_file_share
Date: Fri, 06 May 2022 21:20:29 +0000
Message-ID: <171855.c1120015869@nixpkgs.nixlore.dev>
In-Reply-To: <171855@nixpkgs.nixlore.dev>
References: <171855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171855#issuecomment-1120015869
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [X] Fix infinite recursion when building the manual (`nix -L build -f nixos/release-small.nix nixos.manual.x86_64-linux`) by adding a custom `description` attribute to the `freeformType` of `httpFileShareOpts`.
