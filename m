From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscriptenStdenv: create writable cache directory
Date: Mon, 09 May 2022 21:59:40 +0000
Message-ID: <172207.c1121626414@nixpkgs.nixlore.dev>
In-Reply-To: <172207@nixpkgs.nixlore.dev>
References: <172207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172207#issuecomment-1121626414
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` is failing to build anything new but using `nix-build $NIXPKGS emscriptenPackages.zlib`, `.libxml2`, `.json_c` shows successful builds for me. `.xmlmirror` has more failures but that appears to involve the derivation being a little more brittle, which will require some more tweaks.
