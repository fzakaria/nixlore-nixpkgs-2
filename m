From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update and fix Linphone
Date: Wed, 13 Apr 2022 19:06:19 +0000
Message-ID: <157178.c1098387594@nixpkgs.nixlore.dev>
In-Reply-To: <157178@nixpkgs.nixlore.dev>
References: <157178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157178#issuecomment-1098387594
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ThibaultLemaire Regarding `decaf`: Assuming we're talking about https://github.com/krionbsd/libdecaf, why is Linphone using this library? It seems abandoned which is not great for a cryptography library. The x448 and x25519 ECDH primitives are in OpenSSL/libcrypto as far as I know which you link with anyways.
