From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.tweepy: 3.10.0 -> 4.0.1
Date: Thu, 11 Nov 2021 17:38:22 +0000
Message-ID: <140295.c966492341@nixpkgs.nixlore.dev>
In-Reply-To: <140295@nixpkgs.nixlore.dev>
References: <140295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140295#issuecomment-966492341
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Version 4 dropped support for Python 2 and Python 3.5.
> 
> Does this need to be set too?
> 
> ```nix
>   disabled = pythonOlder "3.6";
> ```

We can set it but it is not required.
