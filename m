From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mitmproxy uninstallable in NixOS 20.09
Date: Tue, 17 Nov 2020 21:50:59 +0000
Message-ID: <103992.c729235406@nixpkgs.nixlore.dev>
In-Reply-To: <103992@nixpkgs.nixlore.dev>
References: <103992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103992#issuecomment-729235406
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mitmproxy/mitmproxy/blob/e9ab1debeaa770b2d32336c8e451fd5cd77b976a/test/mitmproxy/net/test_tcp.py#L317
https://github.com/mitmproxy/mitmproxy/tree/master/test/mitmproxy/net/data/verificationcerts
all certs seem to be rsa rather than elliptic curve (checked via openssl x509 -text -noout -in ...), so probably some other openssl change
