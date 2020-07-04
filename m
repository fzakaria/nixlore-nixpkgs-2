From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.testfixtures: fix build (ignore failing tests)
Date: Sat, 04 Jul 2020 15:27:04 +0000
Message-ID: <91964.r442615803@nixpkgs.nixlore.dev>
In-Reply-To: <91964@nixpkgs.nixlore.dev>
References: <91964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91964#pullrequestreview-442615803
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/91964
5 packages failed to build:
python27Packages.praw python27Packages.prawcore python37Packages.sopel python38Packages.connexion python38Packages.sopel

19 packages built:
gitAndTools.bump2version python27Packages.testfixtures python37Packages.connexion python37Packages.django-simple-captcha python37Packages.praw python37Packages.prawcore python37Packages.scrapy python37Packages.scrapy-deltafetch python37Packages.scrapy-fake-useragent python37Packages.scrapy-splash python37Packages.testfixtures python38Packages.django-simple-captcha python38Packages.praw python38Packages.prawcore python38Packages.scrapy python38Packages.scrapy-deltafetch python38Packages.scrapy-fake-useragent python38Packages.scrapy-splash python38Packages.testfixtures
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
