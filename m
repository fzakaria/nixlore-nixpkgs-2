From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitea/forgejo: create static gzip and brotli files
Date: Mon, 06 Mar 2023 17:43:02 +0000
Message-ID: <218171.c1456618752@nixpkgs.nixlore.dev>
In-Reply-To: <218171@nixpkgs.nixlore.dev>
References: <218171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218171#issuecomment-1456618752
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also my 2 cents on the option name: `precompressAssets`.

Replaced to `preCompressAssets`.

> We already have the `data` output, why not move the entire postInstall step into passthru.data-compressed? Then we save one unnecessary recompilation of the software. In there we pass in the data output of the package itself, compress it and copy it to $out.

Couldn't implement this variant, I did not have enough programming skills
