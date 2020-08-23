From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: completely remove types.loaOf
Date: Sun, 23 Aug 2020 18:59:48 +0000
Message-ID: <96042.c678811350@nixpkgs.nixlore.dev>
In-Reply-To: <96042@nixpkgs.nixlore.dev>
References: <96042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96042#issuecomment-678811350
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We replace the `?` in `id`s for `_` here:

https://github.com/NixOS/nixpkgs/blob/7e545bd7f353692cb803d799a3a5aab98b021b4d/nixos/lib/make-options-doc/options-to-docbook.xsl#L23

The id just comes from the option name itself IIRC.
