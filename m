From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: disable static linking for Go packages
Date: Wed, 07 Sep 2022 08:31:09 +0000
Message-ID: <190034.c1239078235@nixpkgs.nixlore.dev>
In-Reply-To: <190034@nixpkgs.nixlore.dev>
References: <190034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190034#issuecomment-1239078235
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These flags may have been added for reason(s) (valid or not) but we can't really stop them from being re-added or added in other packages.

Maybe we can add a suggestion not to use `-extldflags=-static` unless required in some circumstances to the [docs](https://nixos.org/manual/nixpkgs/unstable/#ssec-go-common-attributes)?
