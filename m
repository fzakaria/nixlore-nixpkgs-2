From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-docs: 0.9.1 -> 0.11.2
Date: Tue, 02 Mar 2021 16:18:48 +0000
Message-ID: <114803.c789027601@nixpkgs.nixlore.dev>
In-Reply-To: <114803@nixpkgs.nixlore.dev>
References: <114803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114803#issuecomment-789027601
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A deps.nix file (generated from vgo2nix) has also been added for use
> with the goDeps argument of buildGoPackage, as terraform-docs would not
> build without it.

Can we use buildGoModule instead?
