From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carlito: Use stdenv.mkDerivation
Date: Wed, 07 Dec 2022 01:11:31 +0000
Message-ID: <204734.c1340237851@nixpkgs.nixlore.dev>
In-Reply-To: <204734@nixpkgs.nixlore.dev>
References: <204734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204734#issuecomment-1340237851
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then this is a general issue for many fonts. The main idea behind this is to reduce the amount of derivations because they always add a small overlay which can be avoided when we are just copying files from $src to $out.
