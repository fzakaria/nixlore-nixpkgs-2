From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Tue, 04 Apr 2023 16:28:31 +0000
Message-ID: <223664.rc1157498143@nixpkgs.nixlore.dev>
In-Reply-To: <223664.patch.bd62420fd387@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev> <223664.patch.bd62420fd387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#discussion_r1157498143
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/stdenv.nix b/pkgs/development/compilers/cudatoolkit/stdenv.nix

why does this need to live in its own file? AFAICT it's only used in one place -- why not just inline it there?
