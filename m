From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: add missing lib inputs
Date: Wed, 03 Mar 2021 12:07:40 +0000
Message-ID: <114290.c789668495@nixpkgs.nixlore.dev>
In-Reply-To: <114290@nixpkgs.nixlore.dev>
References: <114290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114290#issuecomment-789668495
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * The beets plugins are managed inside the `beets` nix expression, so regressions there only are noticed if `beets` is built with the respective plugins enabled.

Could we somehow redo it to use recurseIntoAttrs or at least eval an beets with all plugins?
