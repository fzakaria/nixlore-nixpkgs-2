From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: install static libraries to dev
Date: Sat, 20 Jun 2020 15:26:43 +0000
Message-ID: <90218.r434435532@nixpkgs.nixlore.dev>
In-Reply-To: <90218@nixpkgs.nixlore.dev>
References: <90218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90218#pullrequestreview-434435532
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I like the old way better. Everything expects libraries in lib, and this will lead to tons of unfortunate conditions downstream. I say just have separate builds, or have e.g. `dev-static` and `libs-static` so we have two drop-in replacements that can be used instead of the originals without downstream knowing.
