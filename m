From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustPackage: dont rely on NIX_BUILD_TOP in cargoSetupPostPatchHook
Date: Thu, 15 Sep 2022 16:05:38 +0000
Message-ID: <191251.c1248306573@nixpkgs.nixlore.dev>
In-Reply-To: <191251@nixpkgs.nixlore.dev>
References: <191251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191251#issuecomment-1248306573
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for making this fix, and splitting this commit into its own PR!

I think fixing the two packages in commits before updating the hook is the best way (in this PR).
