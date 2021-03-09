From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gambit: refactor
Date: Tue, 09 Mar 2021 02:19:33 +0000
Message-ID: <113405.c793276274@nixpkgs.nixlore.dev>
In-Reply-To: <113405@nixpkgs.nixlore.dev>
References: <113405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113405#issuecomment-793276274
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Grepping around there are still these that need to be addressed:
```
configure:             OPENSSL_DIR="/usr/local/opt/openssl@1.1"
configure:             LIBS="$LIBS -L/usr/local/opt/openssl/lib -lssl -lcrypto"
configure.ac:             OPENSSL_DIR="/usr/local/opt/openssl@1.1"
configure.ac:             LIBS="$LIBS -L/usr/local/opt/openssl/lib -lssl -lcrypto"
```
