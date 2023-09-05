From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {python3.pkgs.pybind11, cdrtools, nix}: disable fortify hardening on musl
Date: Tue, 05 Sep 2023 20:34:25 +0000
Message-ID: <253471.c1707274064@nixpkgs.nixlore.dev>
In-Reply-To: <253471@nixpkgs.nixlore.dev>
References: <253471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253471#issuecomment-1707274064
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I think it'd be fine to cause the rebuilds as long as this went to staging, where these packages will almost certainly get rebuilds anyway.
