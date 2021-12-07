From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support both latest version and LTS version of QGis
Date: Tue, 07 Dec 2021 08:28:37 +0000
Message-ID: <148213.c987684365@nixpkgs.nixlore.dev>
In-Reply-To: <148213@nixpkgs.nixlore.dev>
References: <148213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148213#issuecomment-987684365
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another issue with the current QGIS package is that the `-DGRASS_PREFIX7` is set incorrectly.
```
-DGRASS_PREFIX7=${grass}/${grass.name}
```
This resolves to `<nix store path>-grass/grass` but the correct directory is `<nix store path>-grass/grass78`.
