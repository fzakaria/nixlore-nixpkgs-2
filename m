From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl-wmbus: init at unstable-2022-05-07
Date: Sat, 18 Mar 2023 13:58:29 +0000
Message-ID: <221814.r1347002029@nixpkgs.nixlore.dev>
In-Reply-To: <221814@nixpkgs.nixlore.dev>
References: <221814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221814#pullrequestreview-1347002029
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to get this to build on darwin by substituting `CC=gcc` by `CC?=gcc` in the uptream makefile.

Since it only deal with stdio data, it's safe to assume it'll work on all unix platforms and doesn't need to be restricted to linux.
