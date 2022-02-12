From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findutils: 4.8.0 -> 4.9.0
Date: Sat, 12 Feb 2022 09:05:55 +0000
Message-ID: <158231.r880838459@nixpkgs.nixlore.dev>
In-Reply-To: <158231@nixpkgs.nixlore.dev>
References: <158231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158231#pullrequestreview-880838459
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```nix
  CFLAGS = [
    # TODO: Revisit upstream issue https://savannah.gnu.org/bugs/?59972
    # https://github.com/Homebrew/homebrew-core/pull/69761#issuecomment-770268478
    "-D__nonnull\\(params\\)="
  ];
```

Worth trying to remove it? It fails the build on upcoming `gcc-12`.

Otherwise looks good.

Reviewed-by: trofi <trofi@users.noreply.github.com>
