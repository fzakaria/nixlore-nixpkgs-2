From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune_3: 3.7.1 -> 3.8.1
Date: Wed, 24 May 2023 10:20:35 +0000
Message-ID: <233595.c1560848706@nixpkgs.nixlore.dev>
In-Reply-To: <233595@nixpkgs.nixlore.dev>
References: <233595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233595#issuecomment-1560848706
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

im aware of the issues with the coq packages. Ill write some patches to the dune files to fix them. They are currently stemming from a bug in 3.8 with how COQPATHis handled. This is only specific to how we package coq in nix.
