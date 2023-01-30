From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] arrow-cpp: 9.0.1 -> 11.0.0
Date: Mon, 30 Jan 2023 10:29:52 +0000
Message-ID: <213324.c1408368015@nixpkgs.nixlore.dev>
In-Reply-To: <213324@nixpkgs.nixlore.dev>
References: <213324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213324#issuecomment-1408368015
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recommend to rebase onto master (with a few conflicts) before running `nixpkgs-review` here.
I rebuilt up to `pyarrow` on staging and had to disable checks for `libarchive`, `e2fsprogs`, and `python3Packages.ephemeral-port-reserve` to get there.
