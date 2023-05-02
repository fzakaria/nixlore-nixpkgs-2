From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.menhir: 20220210 -> 20230428
Date: Tue, 02 May 2023 03:50:03 +0000
Message-ID: <228722.c1530831075@nixpkgs.nixlore.dev>
In-Reply-To: <228722@nixpkgs.nixlore.dev>
References: <228722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228722#issuecomment-1530831075
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks a few things, e.g., `reason`. The change to the signature of `Lr1.reductions` is breaking.
