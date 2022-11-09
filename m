From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] ocamlPackages.ppxlib: 0.24.0 -> 0.28.0
Date: Wed, 09 Nov 2022 19:48:34 +0000
Message-ID: <195515.c1309275020@nixpkgs.nixlore.dev>
In-Reply-To: <195515@nixpkgs.nixlore.dev>
References: <195515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195515#issuecomment-1309275020
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JaneStreet libraries at 0.14 are not compatible with ppxlib ≥ 0.26 but are used in nixpkgs for OCaml 4.08–4.10. Therefore, to avoid breaking too much packages, I’ve kept the default version of ppxlib at 0.24.0 for these versions of OCaml.
