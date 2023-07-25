From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: revert #221707 if stdenv.hostPlatform.isPower
Date: Tue, 25 Jul 2023 21:56:34 +0000
Message-ID: <244436.c1650615427@nixpkgs.nixlore.dev>
In-Reply-To: <244436@nixpkgs.nixlore.dev>
References: <244436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244436#issuecomment-1650615427
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR still doesnt fix `pkgsCross.powernv.linux`.

Current best hope is https://github.com/NixOS/nixpkgs/pull/245449
