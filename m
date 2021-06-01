From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perl.perl-cross-src: 2021-03-21 -> 1.3.6
Date: Tue, 01 Jun 2021 11:20:13 +0000
Message-ID: <125182.r672950763@nixpkgs.nixlore.dev>
In-Reply-To: <125182@nixpkgs.nixlore.dev>
References: <125182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125182#pullrequestreview-672950763
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, however this breaks perldevel since 1.3.6 has removed support for perl 5.33.8.

Would you like to include a bump to perldevel in this PR as well?

```
  perldevel = common {
    perl = pkgs.perldevel;
    buildPerl = buildPackages.perldevel;
    version = "5.35.0";
    sha256 = "0217nbswhkjhw60kng2p64611xna7za681kk30fkriyicd3yph6n";
  };
```
