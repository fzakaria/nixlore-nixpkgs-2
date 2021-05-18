From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkg-config-wrapper: mangle PKG_CONFIG_PATH{,_FOR_BUILD} correctly
Date: Tue, 18 May 2021 04:52:04 +0000
Message-ID: <123415.c842823755@nixpkgs.nixlore.dev>
In-Reply-To: <123415@nixpkgs.nixlore.dev>
References: <123415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123415#issuecomment-842823755
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Woah! I could hardly believe this was problem so long without being caught. Sure enough on 21.09 it's a problem, but zlib is the last package in both lists and only graphviz can't be looked up, and perhaps with the `-I `& `-L` injection we do that wasn't a problem.
