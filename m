From: "Nemo157" <Nemo157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunshine: use cuda compatible libstdc++ when building with cuda support
Date: Wed, 17 Jan 2024 13:56:54 +0000
Message-ID: <235655.c1895865488@nixpkgs.nixlore.dev>
In-Reply-To: <235655@nixpkgs.nixlore.dev>
References: <235655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235655#issuecomment-1895865488
X-GitHub-Login: Nemo157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested doing the same change via a local `.override { cudaSupport = true; stdenv = pkgs-final.cudaPackages.backendStdenv; }` and it works for me, fixing nvenc support.
