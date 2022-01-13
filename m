From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mariadb: support multiple versions
Date: Thu, 13 Jan 2022 06:59:40 +0000
Message-ID: <149684.c1011850112@nixpkgs.nixlore.dev>
In-Reply-To: <149684@nixpkgs.nixlore.dev>
References: <149684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149684#issuecomment-1011850112
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TokuDB is already disabled by default:
```
"-DWITHOUT_TOKUDB=1"
```
If TokuDB is not needed by anyone, then you can leave it unchanged.
