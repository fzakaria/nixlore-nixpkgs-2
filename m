From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtorch-bin: fix CMake library paths for split outputs
Date: Sun, 08 Nov 2020 10:01:43 +0000
Message-ID: <103120.c723554985@nixpkgs.nixlore.dev>
In-Reply-To: <103120@nixpkgs.nixlore.dev>
References: <103120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103120#issuecomment-723554985
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@juliendehos Thank you for reporting this bug. This change should fix the issue for the `libtorch-bin` derivation. I also tested the change with your example repository. Once this is merged, I will make a similar PR for the `pytorch` derivation`.

(Since `libtorch-bin` does not require any compilation, it is nicer for testing these changes.)
