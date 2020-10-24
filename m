From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.TestPerlTidy: 20200412 -> 20200930
Date: Sat, 24 Oct 2020 14:10:41 +0000
Message-ID: <101550.c715920561@nixpkgs.nixlore.dev>
In-Reply-To: <101550@nixpkgs.nixlore.dev>
References: <101550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101550#issuecomment-715920561
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll revise this PR so it goes the other way, as TestPerlTidy requires the newest PerlTidy:

```
perlPackages.TestPerlTidy: 20200412 -> 20200930

dependencies:
perlPackages.PerlTidy: 20200110 -> 20201001
```
