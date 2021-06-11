From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: cross-file: fix used linker
Date: Fri, 11 Jun 2021 18:18:59 +0000
Message-ID: <126567.c859759010@nixpkgs.nixlore.dev>
In-Reply-To: <126567@nixpkgs.nixlore.dev>
References: <126567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126567#issuecomment-859759010
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This cross file is for use in Nix shells. There are various linker issues, but this sounds package specific to me. I leaning against doing this for just meson. Autoconf and Meson should use the same linker, all things being equal.
