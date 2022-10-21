From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-10-13
Date: Fri, 21 Oct 2022 12:33:39 +0000
Message-ID: <195862.c1286901898@nixpkgs.nixlore.dev>
In-Reply-To: <195862@nixpkgs.nixlore.dev>
References: <195862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195862#issuecomment-1286901898
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not aware of anything really blocking this PR. (Perhaps wait a while to finish almost all the builds.)  Comparisons:
- 3 platforms: https://hydra.nixos.org/eval/1783854?compare=1783856
- `aarch64-darwin`: https://hydra.nixos.org/eval/1783854?compare=1783841
We have significantly more newly succeeding than newly failing builds, at least numerically right now.  I hope it's not just because I've done multiple of restart-failed steps due to some transient errors.
