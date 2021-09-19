From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fetcher testing
Date: Sun, 19 Sep 2021 17:58:44 +0000
Message-ID: <136022.c922512485@nixpkgs.nixlore.dev>
In-Reply-To: <136022@nixpkgs.nixlore.dev>
References: <136022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136022#issuecomment-922512485
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Diffception.

> ```diff
> -+      tests = callPackages ../build-support/fetchfirefoxaddon/tests.nix;
> ++      tests = callPackages ../build-support/fetchfirefoxaddon/tests.nix { };
> ```

I also fall into this trap every now and then, fwiw.

> documentation

yes.
