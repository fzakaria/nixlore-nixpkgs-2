From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnova: 0.12.3 -> 0.16
Date: Sun, 29 Nov 2020 04:19:29 +0000
Message-ID: <105317.r540446087@nixpkgs.nixlore.dev>
In-Reply-To: <105317@nixpkgs.nixlore.dev>
References: <105317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105317#pullrequestreview-540446087
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I was going to suggest that you run their "lntest" binary as part of the build (e.g.

```
  doCheck = true;
  checkPhase = "lntest/lntest";
```

...but it turns out that the tests are broken:

```
   Time 41.2 msecs
Test completed: 340 tests, 24 errors.
```

Reviewed-by: lukegb <lukegb@users.noreply.github.com>
