From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-langservers-extracted: repackage with buildNpmPackage
Date: Sun, 18 Jun 2023 19:32:05 +0000
Message-ID: <234888.c1596244406@nixpkgs.nixlore.dev>
In-Reply-To: <234888@nixpkgs.nixlore.dev>
References: <234888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234888#issuecomment-1596244406
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you thought you were using `vscode-langservers-extended` prior to this, you were mistaken because the binaries were never _actually_ built

I personally use only json-language-server. It was working fine. I'm sure that I was using nodePackages.vscode-langservers-extended.

> In fact, we already have all but the markdown server [packaged](https://search.nixos.org/packages?channel=23.05&from=0&size=50&buckets=%7B%22package_attr_set%22%3A%5B%22nodePackages_latest%22%5D%2C%22package_license_set%22%3A%5B%5D%2C%22package_maintainers_set%22%3A%5B%5D%2C%22package_platforms%22%3A%5B%5D%7D&sort=relevance&type=packages&query=vscode+langserver)

Those are very old versions.
