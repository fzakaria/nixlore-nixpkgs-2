From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glslViewer: 1.6.8 -> 2.0.5
Date: Wed, 16 Mar 2022 22:17:31 +0000
Message-ID: <164489.r912339124@nixpkgs.nixlore.dev>
In-Reply-To: <164489@nixpkgs.nixlore.dev>
References: <164489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164489#pullrequestreview-912339124
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the patch!

I took the liberty of changing the base branch from the read-only `nixos-unstable` to the `master` branch -- `nixos-unstable` updates off of `master` once a set of tests pass on an arbitrary revision of that branch.

Additionally, please change your commit to follow the standard Nixpkgs format of `package: old.version -> new.version` (in this case `glslViewer: 1.6.8 -> 2.0.5`).
