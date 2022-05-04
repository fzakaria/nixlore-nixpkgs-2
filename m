From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: Introduce .inputDerivation for shell.nix build convenience
Date: Wed, 04 May 2022 08:11:42 +0000
Message-ID: <95536.c1117038822@nixpkgs.nixlore.dev>
In-Reply-To: <95536@nixpkgs.nixlore.dev>
References: <95536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95536#issuecomment-1117038822
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This attribute is very useful, but due to the way it's implemented it misses some dependencies.
If you pinned Nixpkgs and are going offline for some time, you have to manually add the Nixpkgs tarball (to `nativeBuildInputs` or an environment variable) to save it from the garbage collection.
