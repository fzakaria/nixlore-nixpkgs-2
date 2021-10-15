From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: make codegen-units configurable
Date: Fri, 15 Oct 2021 00:56:48 +0000
Message-ID: <132721.c943875585@nixpkgs.nixlore.dev>
In-Reply-To: <132721@nixpkgs.nixlore.dev>
References: <132721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132721#issuecomment-943875585
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I determined that codegen-units=1 doesn't solve the build reproducibility issue which is sad. It'd still be nice to have this change included though as setting this value is useful anyway.
