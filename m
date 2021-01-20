From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_tools: add 4.12 support
Date: Wed, 20 Jan 2021 17:36:23 +0000
Message-ID: <110009.c763814372@nixpkgs.nixlore.dev>
In-Reply-To: <110009@nixpkgs.nixlore.dev>
References: <110009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110009#issuecomment-763814372
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no need to keep version 6.2. You may set `useDune2 = lib.versionAtLeast ocaml.version "4.12"` (as #108137 is still pending).
