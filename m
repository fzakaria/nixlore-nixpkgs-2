From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: default to v15 in 23.11
Date: Tue, 19 Sep 2023 10:01:49 +0000
Message-ID: <254268.c1725198331@nixpkgs.nixlore.dev>
In-Reply-To: <254268@nixpkgs.nixlore.dev>
References: <254268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254268#issuecomment-1725198331
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think psql 16 is too new for 23.11 release. IIUC timescaledb doesn't yet support psql 16. Probably would be better to wait a bit before making it the default.
