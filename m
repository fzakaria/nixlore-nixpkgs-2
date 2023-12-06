From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: use `llvmPackages_14` from `apple_sdk_11_0`
Date: Wed, 06 Dec 2023 23:11:47 +0000
Message-ID: <253892.c1843836896@nixpkgs.nixlore.dev>
In-Reply-To: <253892@nixpkgs.nixlore.dev>
References: <253892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253892#issuecomment-1843836896
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @quentinmit that's odd -- is it this specific commit that broke `emacs-nox` on 10.14 or could it have been earlier related commits ([bdce9a2](https://github.com/NixOS/nixpkgs/commit/bdce9a2bc24462430553415ee6b00017a24059cb), [f607a78](https://github.com/NixOS/nixpkgs/commit/f607a7851619a6efda5f7c57f0345018a3ea403c))?
> 
> i believe this change should have only affected the `emacs-macport` variant, as `llvmPackages_14` is only used there:
> 
> https://github.com/NixOS/nixpkgs/blob/6be62203abd573b77472606e4848d29e2f1dd961/pkgs/applications/editors/emacs/make-emacs.nix#L138-L140
> 
> sorry for the breakage!

It certainly could have been one of the earlier commits you listed; I assumed it was this one just based on the commit message about switching to a newer SDK. No worries!
