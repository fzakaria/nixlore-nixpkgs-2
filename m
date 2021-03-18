From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trustme: skip disallowed w+x test on aarch64-darwin
Date: Thu, 18 Mar 2021 20:40:32 +0000
Message-ID: <115226.c802280823@nixpkgs.nixlore.dev>
In-Reply-To: <115226@nixpkgs.nixlore.dev>
References: <115226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115226#issuecomment-802280823
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some parts of pyOpenSSL are indeed broken: https://github.com/pyca/pyopenssl/issues/873. I don't think that the entirety of it is broken, since there are basic functions in there that don't require callbacks.
