From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grype: 0.37.0 -> 0.39.0
Date: Mon, 13 Jun 2022 12:20:34 +0000
Message-ID: <177502.c1153846021@nixpkgs.nixlore.dev>
In-Reply-To: <177502@nixpkgs.nixlore.dev>
References: <177502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177502#issuecomment-1153846021
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We were lucky for a while but `x86_64-darwin` is now breaking

Either we need to mark it broken (see syft https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/admin/syft/default.nix#L77-L79) or leave it on `0.37.0` until #101229 is resolved
