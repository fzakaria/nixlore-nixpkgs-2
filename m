From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/release: allow nodejs 16 and openssl 1.1 to be cached on Hydra temporarily
Date: Sat, 20 May 2023 20:33:16 +0000
Message-ID: <233024.c1555993436@nixpkgs.nixlore.dev>
In-Reply-To: <233024@nixpkgs.nixlore.dev>
References: <233024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233024#issuecomment-1555993436
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we should time-gate those builds for the release. Either we do or we don't provide binaries throughout the release.

We could merge this for unstable and revert it in stable after branch-off.
