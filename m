From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Repackage node2nix generated packages using buildNpmPackage
Date: Thu, 17 Oct 2024 18:30:32 +0000
Message-ID: <229475.c2420258735@nixpkgs.nixlore.dev>
In-Reply-To: <229475@nixpkgs.nixlore.dev>
References: <229475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229475#issuecomment-2420258735
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think a `common.nix` approach will work. The packages are packaged using a smattering of different tooling:

https://github.com/orgs/NixOS/projects/83/views/2?filterQuery=thelounge-+-status%3A%22Not+checked%22+
