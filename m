From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teams package is broken
Date: Fri, 24 Feb 2023 10:49:15 +0000
Message-ID: <217473.c1443482974@nixpkgs.nixlore.dev>
In-Reply-To: <217473@nixpkgs.nixlore.dev>
References: <217473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217473#issuecomment-1443482974
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meanwhile, for those having problems with this, you can preload the package from archive.org with `nix-prefetch-url`:

```shell
nix-prefetch-url 'https://web.archive.org/web/20221130115842if_/https://packages.microsoft.com/repos/ms-teams/pool/main/t/teams/teams_1.5.00.23861_amd64.deb' 'sha256-h0YnCeJX//l4TegJVZtavV3HrxjYUF2Fa5KmaYmZW8E='
```

It should build and install successfully after that.
