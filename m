From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-05-12
Date: Tue, 17 May 2022 06:55:32 +0000
Message-ID: <172729.c1128485206@nixpkgs.nixlore.dev>
In-Reply-To: <172729@nixpkgs.nixlore.dev>
References: <172729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172729#issuecomment-1128485206
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current regression list:
- https://hydra.nixos.org/eval/1762195?compare=1762151
- https://hydra.nixos.org/eval/1762195?compare=1762176  (as aarch64-darwin is separate from _trunk_ jobset)

I consider that merge-able, except that 20k builds are still queued.

EDIT: updated the links to newer eval.
