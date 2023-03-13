From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift-format: init at 0.50700.1
Date: Mon, 13 Mar 2023 13:52:16 +0000
Message-ID: <195450.c1466185223@nixpkgs.nixlore.dev>
In-Reply-To: <195450@nixpkgs.nixlore.dev>
References: <195450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195450#issuecomment-1466185223
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is working great for me as an overlay, thank you @scoates 

```
      swift-format =
        (import (pkgs.fetchFromGitHub
          {
            owner = "scoates";
            repo = "nixpkgs";
            rev = "39a90ac4f0ae1b3cb94f8f125b8e7cde5b9e1989";
            sha256 = "sha256-/Oya5SqXXH58E4q6iuwsBZ/fi9S24JIAryZ3g0SBqKQ=";
          }) {inherit (pkgs) system;})
        .swift-format;
```

Looks stale for nearly 6 months now -- any guesses what next steps are for a merge?

Looks like this would also close https://github.com/NixOS/nixpkgs/pull/141422 (I used this one as it is more recent).

cc @rgnns @r-burns
