From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: completely remove types.loaOf
Date: Sun, 23 Aug 2020 13:46:41 +0000
Message-ID: <96042.c678776555@nixpkgs.nixlore.dev>
In-Reply-To: <96042@nixpkgs.nixlore.dev>
References: <96042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96042#issuecomment-678776555
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Option references in docbook are:
- `opt-foo._.bar` when `foo` is `listOf (submodule ..)`
- `opt-foo._name_.bar` for `attrsOf (submodule ..)`
- `opt-foo._name__.bar` for `loaOf (submodule ..)`

This is why the manual fails, the references need to be changed from `_name__` to `_name_`
