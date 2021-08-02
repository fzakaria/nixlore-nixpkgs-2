From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document NixOS module inputs
Date: Mon, 02 Aug 2021 20:04:07 +0000
Message-ID: <132419.c891296016@nixpkgs.nixlore.dev>
In-Reply-To: <132419@nixpkgs.nixlore.dev>
References: <132419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132419#issuecomment-891296016
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The NixOS module internally specifies these arguments:

The module system internally specifies [...]

It's not NixOS-specific; only pioneered with it. (I know you know; typo?)

> `pkgs`

This one can be set through `nixpkgs.pkgs` as well, where at can be extended with overlays.

> the user can add arbitrary attributes

Should we encourage this though? It's a flat namespace and it's not as powerful as options, iirc. So why not put your stuff in the `config` namespace?
