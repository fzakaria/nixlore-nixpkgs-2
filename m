From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keycloak: CRC errors on keycloak 17.0.1
Date: Wed, 27 Apr 2022 00:18:28 +0000
Message-ID: <170539.c1110370078@nixpkgs.nixlore.dev>
In-Reply-To: <170539@nixpkgs.nixlore.dev>
References: <170539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170539#issuecomment-1110370078
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minimized the issue to the missing parameters `sslCertificate` and `sslCertificateKey`, when they are missing, it fails with the error above.

This can be reproduced with: https://clbin.com/bMYYg by doing `nix-build thisfile.nix -A postgres` where `thisfile.nix` is the file containing the previous paste.
