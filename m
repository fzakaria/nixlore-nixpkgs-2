From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron: mark insecure versions (3,4,5) and require explicit version of electron in packages
Date: Thu, 09 Jul 2020 20:24:52 +0000
Message-ID: <89758.c656333776@nixpkgs.nixlore.dev>
In-Reply-To: <89758@nixpkgs.nixlore.dev>
References: <89758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89758#issuecomment-656333776
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Conflict is hopefully minor :).

It was. :-) Resolved the conflict in de5799f3e75d2368c441a88364dc42cb2ca4335c

> what uses (out-of-tree?) might there be for a generic electron alias that points to latest?

`pkgs/applications/misc/nix-tour/default.nix` uses electron without version, but I think that's the only in-tree package that does that
