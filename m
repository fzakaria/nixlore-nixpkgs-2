From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.nbconvert: use mistune 2.x
Date: Mon, 15 Aug 2022 20:15:38 +0000
Message-ID: <186804.c1215744320@nixpkgs.nixlore.dev>
In-Reply-To: <186804@nixpkgs.nixlore.dev>
References: <186804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186804#issuecomment-1215744320
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick glance shows that, along with `nbclassic`, the failing packages were broken by the previous Python updates:
 
- https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.arviz.x86_64-linux
- https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.folium.x86_64-linux
- https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.osmnx.x86_64-linux
- https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.pymc.x86_64-linux
- https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.treex.x86_64-linux
