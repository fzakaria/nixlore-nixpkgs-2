From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: delete the NIX_COREFOUNDATION_RPATH sledgehammer
Date: Fri, 05 May 2023 02:16:04 +0000
Message-ID: <226048.c1535613487@nixpkgs.nixlore.dev>
In-Reply-To: <226048@nixpkgs.nixlore.dev>
References: <226048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226048#issuecomment-1535613487
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebuilt a handful of the "newly failing" python packages and `kitty`, and they all succeeded. I also enabled sandbox and rebuilt another handful, no difference. I rebased to master; can we try again or is there some other way for me to reproduce the failing builds?

My reference: https://hydra.nixos.org/eval/1793921?compare=1793915#tabs-now-fail
