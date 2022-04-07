From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.caqti: 1.5.1 -> 1.7.0
Date: Thu, 07 Apr 2022 08:15:40 +0000
Message-ID: <165614.c1091273452@nixpkgs.nixlore.dev>
In-Reply-To: <165614@nixpkgs.nixlore.dev>
References: <165614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165614#issuecomment-1091273452
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `caqti-driver-sqlite3` with OCaml < 4.08. Can someone please set a proper `minimalOCamlVersion` to this library (and check that no other breakage happened).
