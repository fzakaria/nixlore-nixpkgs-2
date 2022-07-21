From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal: 1.14.4 -> 1.14.5
Date: Thu, 21 Jul 2022 12:32:04 +0000
Message-ID: <182314.r1046448470@nixpkgs.nixlore.dev>
In-Reply-To: <182314@nixpkgs.nixlore.dev>
References: <182314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182314#pullrequestreview-1046448470
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Right, the portals installed test has been broken [for a while](https://github.com/NixOS/nixpkgs/pull/170918).

```
SUMMARY: total=6; passed=5; skipped=0; failed=1; user=55.6s; system=28.6s; maxrss=26032
FAIL: xdg-desktop-portal/test-portals.test (Child process killed by signal 6)
```

Most likely something to do with geoclue.

Thanks for the bump.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
