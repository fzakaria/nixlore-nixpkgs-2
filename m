From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] Python: change bootstrapping.
Date: Wed, 16 Aug 2023 03:38:02 +0000
Message-ID: <248866.c1679910970@nixpkgs.nixlore.dev>
In-Reply-To: <248866@nixpkgs.nixlore.dev>
References: <248866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248866#issuecomment-1679910970
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have rebased this on staging-next for now to make it a little easier to reason about for me. I propose:

1. For commits that are merged into `master`, pick it up after it's been merged into `staging-next`.
2. For commits that are merged into `staging`, cherry-pick over to here and when it comes time to rebase this onto `staging`, it should be de-duplicated.
