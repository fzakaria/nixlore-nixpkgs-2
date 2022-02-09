From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: fix packages.json.br for tarball
Date: Wed, 09 Feb 2022 17:02:50 +0000
Message-ID: <158548.c1033986958@nixpkgs.nixlore.dev>
In-Reply-To: <158548@nixpkgs.nixlore.dev>
References: <158548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158548#issuecomment-1033986958
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Repology requires a pointer to package sources, so one could at least trace where a version comes from and see how something is packaged.

@AMDmi3 as far as I can tell, this is just pointing to `meta.description`. Packages missing this, we can fix over time. New package additions require meta to be filled out, but that hasn't always been the case. The big one is generated package sets like `r` or `perlPackages`
