From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 4.8.0 -> 4.9.0
Date: Mon, 14 Nov 2022 10:58:14 +0000
Message-ID: <194302.c1313481295@nixpkgs.nixlore.dev>
In-Reply-To: <194302@nixpkgs.nixlore.dev>
References: <194302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194302#issuecomment-1313481295
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could potentially disable the [dnsPropagationCheck](https://search.nixos.org/options?channel=22.05&show=security.acme.certs.%3Cname%3E.dnsPropagationCheck&from=0&size=50&sort=relevance&type=packages&query=dnsProp) in the mean time, assuming your provider instantly sets new records. Otherwise yeah you might have to wait. If you can figure out a patch for lego itself you could inject and build that in NixOS too using an overlay.
