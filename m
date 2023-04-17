From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPackages.certifi: add support for system-wide cacert
Date: Mon, 17 Apr 2023 14:53:51 +0000
Message-ID: <225294.c1511523609@nixpkgs.nixlore.dev>
In-Reply-To: <225294@nixpkgs.nixlore.dev>
References: <225294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225294#issuecomment-1511523609
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gador The cacert.pem inside the certifi package is a fallback, that gets used, when no `NIX_SSL_CA_PATH` gets set, which shouldn't be the case, because we propagate cacert's setup-hook, which sets it.

@mweinelt I thought so, too. Unfortunately this didn't work in my NixOS config and I got the SSL connection error when I tried using jellyfin for kodi..
