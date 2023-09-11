From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_1_1: 1.1.1v -> 1.1.1w
Date: Mon, 11 Sep 2023 19:17:38 +0000
Message-ID: <254574.c1714444705@nixpkgs.nixlore.dev>
In-Reply-To: <254574@nixpkgs.nixlore.dev>
References: <254574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254574#issuecomment-1714444705
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well somewhat, yes. OpenSSL 1.1.1w is the final release for the OpenSSL 1.1 series and with this release it's reached its EOL date and there will be no further support. We still have some dependents on it though, so as far as I know it will stay in `permittedInsecurePackages` until the 23.11 release, at which point it will be removed from that list and thus be marked insecure.
