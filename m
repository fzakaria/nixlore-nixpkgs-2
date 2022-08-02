From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: woodpecker-cli: fails to find certs
Date: Tue, 02 Aug 2022 20:21:28 +0000
Message-ID: <184875.c1203176267@nixpkgs.nixlore.dev>
In-Reply-To: <184875@nixpkgs.nixlore.dev>
References: <184875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184875#issuecomment-1203176267
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, they also (claim to, and as far as I can understand the source, they do) respect the SSL_CERT_FILE and SSL_CERT_DIR env vars, which I've tried to set with `${pkgs.cacert.out}/etc/ss/certs/ca-bundle.crt`, but to no avail.

Was this (`ss` instead of `ssl`) a typo you made in writing this comment, or the actual testing? (Just making sure.)
