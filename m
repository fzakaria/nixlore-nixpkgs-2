From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mongodb-4_2: 4.2.19 -> 4.2.24
Date: Sun, 19 Mar 2023 18:19:02 +0000
Message-ID: <222045.c1475352478@nixpkgs.nixlore.dev>
In-Reply-To: <222045@nixpkgs.nixlore.dev>
References: <222045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222045#issuecomment-1475352478
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This error existed before though. You can probably remove the Darwin patch and make `meta.broken = stdenv.isDarwin;`

It seems this only happens because there is no relevant mozjs config generated - I believe it only affects aarch64-darwin.

See also: https://groups.google.com/g/mongodb-dev/c/G-kGjZEEam0/m/VSVB9fYCBAAJ
