From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dssp: 4.2.2.1 -> 4.3.1; libcifpp: 5.0.8 -> 5.1.0.1; libmcfp: 1.2.3 -> 1.2.4
Date: Wed, 28 Jun 2023 15:53:38 +0000
Message-ID: <235322.c1611689044@nixpkgs.nixlore.dev>
In-Reply-To: <235322@nixpkgs.nixlore.dev>
References: <235322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235322#issuecomment-1611689044
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you mark libcifpp as broken on `stdenv.isDarwin`? It fails to build on ofBorg.
