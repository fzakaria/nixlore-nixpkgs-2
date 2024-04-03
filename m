From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gfal2: init at 2.22.2; gfal2-python: init at 1.12.2; gfal2-util: init at 1.8.1
Date: Wed, 03 Apr 2024 15:12:20 +0000
Message-ID: <200100.c2034890469@nixpkgs.nixlore.dev>
In-Reply-To: <200100@nixpkgs.nixlore.dev>
References: <200100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200100#issuecomment-2034890469
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aarch64-darwin build jobs have been queued for about a day. x86_64-darwin passing the functionality test (`gfal2-util.tests`, targeting `gal2-copy` and `gfal2-ls` through XRootD-based source) should be a strong indication that gfal2-util builds and runs on Darwin.

Mark the PR ready for review.
