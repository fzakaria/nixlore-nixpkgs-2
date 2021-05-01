From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-pmos-mobile: init at -pmos-2.2.0
Date: Sat, 01 May 2021 23:57:12 +0000
Message-ID: <121356.c830711317@nixpkgs.nixlore.dev>
In-Reply-To: <121356@nixpkgs.nixlore.dev>
References: <121356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121356#issuecomment-830711317
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda 

> Why don't we call the package `mobile-config-firefox`? That's what the AUR and postmarketOS do: https://repology.org/project/mobile-config-firefox/versions.

It's the config itself rather than the wrapped browser with the `firefox` executable. Here I call it `mobile-config-firefox` as well but don't expose it in `all-packages` as it's not meant to be consumed alone.
