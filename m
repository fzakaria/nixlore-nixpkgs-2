From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: Wrap once, python is optional
Date: Sun, 29 May 2022 23:32:14 +0000
Message-ID: <175089.c1140546331@nixpkgs.nixlore.dev>
In-Reply-To: <175089@nixpkgs.nixlore.dev>
References: <175089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175089#issuecomment-1140546331
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased and removed the explicit `makeWrapper` dependency which is
no longer required (pulled in through Qt already).
