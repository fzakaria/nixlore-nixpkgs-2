From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.{lwt,ocplib-endian}: fix for OCaml >= 5
Date: Wed, 19 Apr 2023 12:35:30 +0000
Message-ID: <227050.c1514659050@nixpkgs.nixlore.dev>
In-Reply-To: <227050@nixpkgs.nixlore.dev>
References: <227050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227050#issuecomment-1514659050
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do you restrict the patches to OCaml ≥ 5.0? This PR changes the derivation hashes even when the patch is not applied and causes rebuild…

Also, the commit message (and the title of this PR) is rather misleading.
