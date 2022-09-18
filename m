From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] clang-tools: move into llvmPackages
Date: Sun, 18 Sep 2022 13:32:42 +0000
Message-ID: <191698.c1250296543@nixpkgs.nixlore.dev>
In-Reply-To: <191698@nixpkgs.nixlore.dev>
References: <191698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191698#issuecomment-1250296543
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just seperate those Python scripts to a new output `python`, so that packages depending on clang-tools won't be forced to have Python in their closures.

It will still be installed as `meta.outputsToInstall` are set to include `"python"`.

Thank you for your time and patience.
