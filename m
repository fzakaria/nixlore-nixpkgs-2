From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.reason-native: init 2020-07-18-a33f152
Date: Thu, 10 Jun 2021 06:23:25 +0000
Message-ID: <125427.c858344627@nixpkgs.nixlore.dev>
In-Reply-To: <125427@nixpkgs.nixlore.dev>
References: <125427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125427#issuecomment-858344627
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The good fix for `minimalOCamlVersion` would be to accept it in `buildDunePackage`.

Some of my previous comments are still relevant:

> Since this is part of `ocamlPackages`, you should take each OCaml dependency as a separate argument (instead of the whole `ocamlPackages` set).

> Either add each package independently or gather them within a “scope” (defined using newScope).
