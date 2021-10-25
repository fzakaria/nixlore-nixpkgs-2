From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Mon, 25 Oct 2021 10:31:29 +0000
Message-ID: <126411.c950776075@nixpkgs.nixlore.dev>
In-Reply-To: <126411@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#issuecomment-950776075
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it would be, but we have been stuck for a bit. This is just a technicality of release stabilization: We disallow breaking changes (e. g. major releases) to some packages in nixpkgs in order to minimize the risk of running into serious regressions. We had a particularly bad experience with LLVM for 21.05 since it is used in quite different ways across multiple platforms.
