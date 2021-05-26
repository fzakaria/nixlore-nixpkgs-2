From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim-qt-unwrapped is not compiling
Date: Wed, 26 May 2021 17:34:33 +0000
Message-ID: <124198.c848975493@nixpkgs.nixlore.dev>
In-Reply-To: <124198@nixpkgs.nixlore.dev>
References: <124198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124198#issuecomment-848975493
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fortuneteller2k `sandbox-paths =` is still being added to `nix.conf`. I needed to create a new `shell.nix` but it was failing to build one of libs because of  `sandbox-paths =`, removing  `sandbox-paths =` make it work.
