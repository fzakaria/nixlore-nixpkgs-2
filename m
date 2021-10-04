From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.tweepy: 3.10.0 -> 4.0.1
Date: Mon, 04 Oct 2021 02:28:41 +0000
Message-ID: <140295.c933095338@nixpkgs.nixlore.dev>
In-Reply-To: <140295@nixpkgs.nixlore.dev>
References: <140295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140295#issuecomment-933095338
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 4 dropped support for Python 2 and Python 3.5.

Does this need to be set too?

``` nix
  disabled = pythonOlder "3.6";
```
