From: "zakkor" <zakkor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord requires upgrade to 0.0.12
Date: Wed, 24 Mar 2021 09:10:34 +0000
Message-ID: <97828.c805630714@nixpkgs.nixlore.dev>
In-Reply-To: <97828@nixpkgs.nixlore.dev>
References: <97828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97828#issuecomment-805630714
X-GitHub-Login: zakkor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess there is not much else that can be done other than doing:
```
nix-env -f https://github.com/NixOS/nixpkgs/archive/release-<LATEST_VERSION>.tar.gz -iA discord
```
