From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hardening flags: enable `fortify3` by default
Date: Wed, 28 Jun 2023 17:25:54 +0000
Message-ID: <224822.c1611811770@nixpkgs.nixlore.dev>
In-Reply-To: <224822@nixpkgs.nixlore.dev>
References: <224822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224822#issuecomment-1611811770
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for providing the references. I think I have seen something like that but I couldn't find it on the links at the top of this PR.

Here's a -small evaluation: https://hydra.nixos.org/eval/1797023?compare=1797074#tabs-now-fail
if you disregard the timeouts, it already did find some build regression(s).  Any idea if most of the regressions we expect will be trivial to resolve?  (in which case we could most likely handle them during `staging-next`, as a separate jobset would be much more stress on the infra and probably slower, too)
