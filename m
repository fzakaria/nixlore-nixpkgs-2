From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mitmproxy uninstallable in NixOS 20.09
Date: Tue, 17 Nov 2020 21:34:23 +0000
Message-ID: <103992.c729227577@nixpkgs.nixlore.dev>
In-Reply-To: <103992@nixpkgs.nixlore.dev>
References: <103992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103992#issuecomment-729227577
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

following the branch bisect points at 39447e15915566daf53104409fa74d3f0c92f73b which just bumps openssl 1.1.1.g->1.1.1h
Not very clear from Changelog https://www.openssl.org/news/changelog.html#openssl-111 what could be the cause, could be
> Certificates with explicit curve parameters are now disallowed in verification chains if the X509_V_FLAG_X509_STRICT flag is used.
