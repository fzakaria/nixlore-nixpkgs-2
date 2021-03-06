From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages: recurse into all ocamlPackages sets
Date: Sat, 06 Mar 2021 17:08:41 +0000
Message-ID: <115246.c791991215@nixpkgs.nixlore.dev>
In-Reply-To: <115246@nixpkgs.nixlore.dev>
References: <115246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115246#issuecomment-791991215
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR causes 5000+ (re)builds. If these are 5000+ new builds, then I am against this change.

6618 new packages per platform.

> How long does it take to build the whole ocaml set on say a quad core machine?

With a max of 40 concurrent jobs half of the packages (~3500 of ~6618) took 35 minutes.
