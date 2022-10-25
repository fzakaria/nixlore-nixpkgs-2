From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyscf: fix build with libxc-6.0.0
Date: Tue, 25 Oct 2022 09:02:37 +0000
Message-ID: <197603.c1290224527@nixpkgs.nixlore.dev>
In-Reply-To: <197603@nixpkgs.nixlore.dev>
References: <197603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197603#issuecomment-1290224527
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. Was hoping that the `test_lda` that I had to disable in the last update would work now with the new LibXC version but it still doesn't, so let's merge :)
