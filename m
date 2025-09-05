From: "thielema" <thielema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.med-module: reactive examples
Date: Fri, 05 Sep 2025 08:07:58 +0000
Message-ID: <236047.c3257457392@nixpkgs.nixlore.dev>
In-Reply-To: <236047@nixpkgs.nixlore.dev>
References: <236047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236047#issuecomment-3257457392
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Thu, 4 Sep 2025, Wolfgang Walther wrote:

> [9132420?s=20&v=4] wolfgangwalther left a comment (NixOS/nixpkgs#236047)
>
> Rebased and fixed commit message.
>
> Does not build, yet, though. Fails with:
>
> Encountered missing or private dependencies:
>     HPDF >=1.6 && <1.7, filepath >=1.3 && <1.5
>
> These also can't be jailbroken, haven't looked deeper.

I relaxed the version bounds at Hackage. The examples should now be
buildable.
