From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreoffice-fresh: 7.0.4.2 -> 7.1.0.3 & libreoffice-still: 6.3.5.2 -> 7.0.4.2
Date: Thu, 04 Feb 2021 13:59:34 +0000
Message-ID: <111887.c773321554@nixpkgs.nixlore.dev>
In-Reply-To: <111887@nixpkgs.nixlore.dev>
References: <111887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111887#issuecomment-773321554
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will look into enabling PostgreSQL by default.

I think the main problem is that it pulls in the full postgresql library although that may be avoided using `postgresql.libs`. But it would still need to build that. So I don't know if that is wanted although most people likely get it from the cache.
