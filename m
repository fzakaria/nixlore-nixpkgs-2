From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] mariadb: 10.4.14 -> 10.4.15 (CVE-2020-15180)
Date: Fri, 23 Oct 2020 16:18:04 +0000
Message-ID: <101463.c715439909@nixpkgs.nixlore.dev>
In-Reply-To: <101463@nixpkgs.nixlore.dev>
References: <101463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101463#issuecomment-715439909
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > better question would be, why is mariadb causing kde rebuilds?
> 
> Pretty sure `mariadb` is baked into `qt` because of the `QSql` modules.

I think that's true for the `maria-connector` but actual mariadb, seems to be akonadi
