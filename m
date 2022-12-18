From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 3.6.2 -> 4.0.1
Date: Sun, 18 Dec 2022 07:04:41 +0000
Message-ID: <206559.c1356710482@nixpkgs.nixlore.dev>
In-Reply-To: <206559@nixpkgs.nixlore.dev>
References: <206559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206559#issuecomment-1356710482
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding the missing libraries to the buildInputs worked for me over at #206614. I wonder though, why does it require OpenSSL 1.1 specifically?

You added the libraries, but you added `autoPatchelfHook`, if I understood correctly.

EDIT: `openssl` is needed for `libssl.so.1.1` and `libcrypto.so.1.1`.
