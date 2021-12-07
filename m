From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: CoBang
Date: Tue, 07 Dec 2021 13:25:54 +0000
Message-ID: <149074.c987924388@nixpkgs.nixlore.dev>
In-Reply-To: <149074@nixpkgs.nixlore.dev>
References: <149074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149074#issuecomment-987924388
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so it is not possible to build it from meson as it just wraps the flatpak to generate, so it is not the preferred approach.

I was able to package `single-version` and `kiss-headers`. But, now the issue is with the `zbar` library for Python. This is something I haven't been able to build as it requires some C knowledge to understand the issue.
