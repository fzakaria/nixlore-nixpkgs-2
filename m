From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woodpecker-server: 0.15.8 -> 0.15.11
Date: Mon, 15 May 2023 20:09:32 +0000
Message-ID: <232073.r1427295514@nixpkgs.nixlore.dev>
In-Reply-To: <232073@nixpkgs.nixlore.dev>
References: <232073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232073#pullrequestreview-1427295514
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mmh looks like the rogue log issue has re-appeared

```
9:08PM ??? github.com/woodpecker-ci/woodpecker/cli/common/zerologger.go:20 > LogLevel = trace
```

EDIT: it _looks_ to be on purpose? `WOODPECKER_LOG_LEVEL=fatal .woodpecker-cli` does not display the log message.
