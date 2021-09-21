From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fetcher testing
Date: Tue, 21 Sep 2021 12:36:45 +0000
Message-ID: <136022.c923944541@nixpkgs.nixlore.dev>
In-Reply-To: <136022@nixpkgs.nixlore.dev>
References: <136022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136022#issuecomment-923944541
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed. Ofborg tries to autocall the functor instead of using the attribute.

```
Cannot nix-instantiate `fetchgit.tests' because:
error: cannot auto-call a function that has an argument without a default value ('url')
```

I'll leave ofborg out of scope for now and merge this when ofborg is done.
