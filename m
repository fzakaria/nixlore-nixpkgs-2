From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-05-04
Date: Wed, 04 May 2022 15:48:56 +0000
Message-ID: <171497.c1117514840@nixpkgs.nixlore.dev>
In-Reply-To: <171497@nixpkgs.nixlore.dev>
References: <171497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171497#issuecomment-1117514840
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this broke `gfortran` (and probably `gcc`) on aarch64-darwin. My guess is that this patch needs to be updated or removed after #170121: https://github.com/NixOS/nixpkgs/blob/3c36acf988e6f7e104adea166124fa8451e9abfe/pkgs/development/compilers/gcc/11/default.nix#L72

@bobrik initially introduced it, maybe they know how to update it? Otherwise I will try tonight. Is it acceptable to send a PR directly to `staging-next` to fix this?
