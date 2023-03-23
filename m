From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.magic-trace: init at 1.1.0
Date: Thu, 23 Mar 2023 17:39:52 +0000
Message-ID: <222652.c1481614961@nixpkgs.nixlore.dev>
In-Reply-To: <222652@nixpkgs.nixlore.dev>
References: <222652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222652#issuecomment-1481614961
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl I patched `spacetime_lib` so that it is compatible with `owee` 0.6 however I also had to reduce the dune version for Owee which is fine since it doesn't need a modern dune. The issue with using Dune 3 is that spacetime_lib cannot find the spacetime_raw compiler lib so there is probably some OCaml compile lib meta detection logic that changed in Dune 3. Not really worth investigating tbh.
