From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lhs2tex: distribute again
Date: Fri, 21 Apr 2023 07:52:03 +0000
Message-ID: <227406.c1517421149@nixpkgs.nixlore.dev>
In-Reply-To: <227406@nixpkgs.nixlore.dev>
References: <227406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227406#issuecomment-1517421149
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not aware of any problem with using texlive on Hydra.  The old commit is shortly _before_ texlive got split from huge derivations to tiny ones (https://github.com/NixOS/nixpkgs/commit/0fdb93864ee81056238b6bdd368b5db23e8ef2cf) so maybe before then it was being avoided on Hydra?  I don't recall.
