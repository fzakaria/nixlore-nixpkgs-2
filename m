From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Sun, 16 May 2021 19:22:54 +0000
Message-ID: <105026.c841864613@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-841864613
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that would be a good approach.  Anyway, first we need to do the cross-build (on Hydra), then that bootstrap need to be uploaded to tarballs.nixos.org and its hashes pushed to the branch.  At least that's how I understood the plan.
