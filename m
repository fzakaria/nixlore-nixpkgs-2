From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: build NixOS/Nixpkgs manuals
Date: Sun, 06 Dec 2020 08:35:45 +0000
Message-ID: <106036.c739472713@nixpkgs.nixlore.dev>
In-Reply-To: <106036@nixpkgs.nixlore.dev>
References: <106036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106036#issuecomment-739472713
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest this runs after ofborg, which looking at the other workflow could be achieved with
```
on:
  check_suite:
    types: [ completed ]
```
and abort this workflow if the stdenv-rebuild label is present or when the target branch is staging.
