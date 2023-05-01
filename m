From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: prismlauncher
Date: Mon, 01 May 2023 20:44:30 +0000
Message-ID: <229358.c1530223118@nixpkgs.nixlore.dev>
In-Reply-To: <229358@nixpkgs.nixlore.dev>
References: <229358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229358#issuecomment-1530223118
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is really weird. Looks like something went and replace the first occurrence of `8` in the source files with `(8, False)` in `tomlplusplus`.

This is how it's supposed to look: https://github.com/marzer/tomlplusplus/blob/ad55bae8a11a6eee39e2292b01e95b529b105767/cmake/tomlplusplusConfigVersion.cmake.meson.in
