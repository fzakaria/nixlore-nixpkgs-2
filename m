From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-interactive: drop in favor of enabling readline support by default
Date: Wed, 02 Feb 2022 17:53:45 +0000
Message-ID: <157506.c1028201708@nixpkgs.nixlore.dev>
In-Reply-To: <157506@nixpkgs.nixlore.dev>
References: <157506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157506#issuecomment-1028201708
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only downside is that it pulls in ncurses and readline which both only depend on glibc.

very few are building on staging, where stdenv rebuilds would occur
