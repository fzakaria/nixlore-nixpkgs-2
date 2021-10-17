From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: remove build references from cross compiles
Date: Sun, 17 Oct 2021 17:42:39 +0000
Message-ID: <138580.c945165530@nixpkgs.nixlore.dev>
In-Reply-To: <138580@nixpkgs.nixlore.dev>
References: <138580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138580#issuecomment-945165530
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do currently build entire cross systems with this change, though it's worth noting that if anything did need these and has glib in `nativeBuildInputs`, they'll come from `buildPackages.glib` via splicing which will not have these files removed (unless doing a canadian cross I guess?).
