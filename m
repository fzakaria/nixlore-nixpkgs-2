From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.med-module: reactive examples
Date: Thu, 04 Sep 2025 13:40:02 +0000
Message-ID: <236047.c3253785541@nixpkgs.nixlore.dev>
In-Reply-To: <236047@nixpkgs.nixlore.dev>
References: <236047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236047#issuecomment-3253785541
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and fixed commit message.

Does not build, yet, though. Fails with:
```
Encountered missing or private dependencies:
    HPDF >=1.6 && <1.7, filepath >=1.3 && <1.5
```
These also can't be jailbroken, haven't looked deeper.
