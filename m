From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.testpath: fix build reproducibility
Date: Tue, 04 Apr 2023 14:19:46 +0000
Message-ID: <223776.r1371107680@nixpkgs.nixlore.dev>
In-Reply-To: <223776@nixpkgs.nixlore.dev>
References: <223776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223776#pullrequestreview-1371107680
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested the offending file is indeed gone, `stdenv.targetPlatform.isWindows` seems like the right conditional.

Reviewed-by: raboof <raboof@users.noreply.github.com>
