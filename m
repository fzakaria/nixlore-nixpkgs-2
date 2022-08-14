From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: remove nss from LD_LIBRARY_PATH
Date: Sun, 14 Aug 2022 12:24:27 +0000
Message-ID: <186603.c1214360541@nixpkgs.nixlore.dev>
In-Reply-To: <186603@nixpkgs.nixlore.dev>
References: <186603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186603#issuecomment-1214360541
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general you can set  `export LD_DEBUG=libs` if you want glibc to provide you more logging on library loading.
