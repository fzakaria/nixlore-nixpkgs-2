From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm*: patch to fix a test on older CPUs
Date: Thu, 13 May 2021 08:55:32 +0000
Message-ID: <122803.c840420776@nixpkgs.nixlore.dev>
In-Reply-To: <122803@nixpkgs.nixlore.dev>
References: <122803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122803#issuecomment-840420776
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `uops-CMOV16rm-noreg.s` doesn't exist on LLVM 8 and earlier and I can't see those touched in the previous PR, so I hope those are OK.
