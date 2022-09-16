From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.reportlab: drop tests on aarch64-darwin
Date: Fri, 16 Sep 2022 09:16:34 +0000
Message-ID: <191460.c1249127685@nixpkgs.nixlore.dev>
In-Reply-To: <191460@nixpkgs.nixlore.dev>
References: <191460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191460#issuecomment-1249127685
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/eval/1780812?filter=reportlab

Oh wait, one of the two succeeded on retrying, so it's not even deterministic.  On master it regressed about the same time: https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/python310Packages.reportlab.aarch64-darwin
