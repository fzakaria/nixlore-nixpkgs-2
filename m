From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 5.7.18, nixos/firefly-iii: init
Date: Thu, 13 Oct 2022 19:00:45 +0000
Message-ID: <184362.c1278051818@nixpkgs.nixlore.dev>
In-Reply-To: <184362@nixpkgs.nixlore.dev>
References: <184362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184362#issuecomment-1278051818
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eliandoran I also get a warning that firefly is not able to set the locale, this can probably resolved by passing [glibclocales](https://search.nixos.org/packages?channel=22.05&show=glibcLocales&from=0&size=50&sort=relevance&type=packages&query=glibclocal) to the php daemon or nginx, I did not manage to get it working though.
