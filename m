From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages.ghc: 8.10.7 -> 9.0.2
Date: Wed, 20 Apr 2022 06:13:19 +0000
Message-ID: <160733.c1103509394@nixpkgs.nixlore.dev>
In-Reply-To: <160733@nixpkgs.nixlore.dev>
References: <160733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733#issuecomment-1103509394
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I just stumbled across this. I maintain the `naproche` package which is a Haskell executable that broke with this update. But I was not notified and only saw it when trying to update my nixpkgs and seeing that isabelle does not build any more (because of its dependency on naproche).
Is there somewhere I need to register `naproche` so it will get caught here in the next round of updates? I fixed the issue now in upstream and created a PR to update the version in nixpkgs: https://github.com/NixOS/nixpkgs/pull/169400
Next time this could be done earlier
