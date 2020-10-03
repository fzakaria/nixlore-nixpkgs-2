From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] volctl: 0.6.3 -> 0.8.0
Date: Sat, 03 Oct 2020 08:22:41 +0000
Message-ID: <99410.r501530160@nixpkgs.nixlore.dev>
In-Reply-To: <99410@nixpkgs.nixlore.dev>
References: <99410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99410#pullrequestreview-501530160
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Even after fixing the download I get build errors about missing dependencies:
```
ERROR: Could not find a version that satisfies the requirement PyYAML (from volctl==0.8.0) (from versions: none)
ERROR: No matching distribution found for PyYAML (from volctl==0.8.0)
```

The commit message should also be formatted `volctl: 0.6.3 -> 0.8.0` on the first line of the message, not just the pull request. Amending the commit should solve that for you.

Also, thank you for the pull request, just need to fix a couple of things and it should all be fine :)
