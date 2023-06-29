From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/searx: add configuration for redis and limiter settings
Date: Thu, 29 Jun 2023 14:27:24 +0000
Message-ID: <240325.c1613279983@nixpkgs.nixlore.dev>
In-Reply-To: <240325@nixpkgs.nixlore.dev>
References: <240325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240325#issuecomment-1613279983
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you add yourself as maintainer?

Done.

The limiter settings are specific to SearXNG, ~~but redis should work for both Searx and SearXNG.~~ I've just checked and Searx itself doesn't need or use redis at all, so both settings are specific to NG.
