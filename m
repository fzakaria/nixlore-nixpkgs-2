From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update bcachefs, fix build in hydra
Date: Thu, 17 Sep 2020 21:25:19 +0000
Message-ID: <97599.c694508130@nixpkgs.nixlore.dev>
In-Reply-To: <97599@nixpkgs.nixlore.dev>
References: <97599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97599#issuecomment-694508130
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build wasn't consistently broken but flaky: https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.bcachefs-tools.x86_64-linux  For example, it succeeded for me locally just before merging even though the same failed on Hydra (same for current 20.09), so it seems unclear whether this PR addresses the flakiness.
