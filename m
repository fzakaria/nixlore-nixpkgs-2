From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: aarch64-linux: gcc9 -> gcc12
Date: Sat, 11 Feb 2023 19:13:33 +0000
Message-ID: <207135.c1426856869@nixpkgs.nixlore.dev>
In-Reply-To: <207135@nixpkgs.nixlore.dev>
References: <207135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207135#issuecomment-1426856869
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was able to build the bootstrap components, verify all the hashes match, and build the original problem children `pkgs.dejagnu` and `pkgs.icu`. Will kick off a full system rebuild overnight on this branch.

@vcunat Can you set us up with the Hydra job to get the bootstrap components built officially?
