From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Waf: refactor
Date: Sat, 02 Sep 2023 02:31:31 +0000
Message-ID: <249251.c1703652029@nixpkgs.nixlore.dev>
In-Reply-To: <249251@nixpkgs.nixlore.dev>
References: <249251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249251#issuecomment-1703652029
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on a PR that touches `python3Packages.cairosvg`, which apparently has `jack2` as a transitive dependency. `pkgsCross.armv7l-hf-multiplatform.python3Packages.cairosvg` builds fine in 094bfcf23765c4f4630088fdba2bff3c3a549e9e from staging a few days ago. I tried to rebase on the latest staging and it no longer evaluates after this PR.
