From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongoc: rework packaging
Date: Thu, 25 May 2023 03:47:23 +0000
Message-ID: <233916.c1562217158@nixpkgs.nixlore.dev>
In-Reply-To: <233916@nixpkgs.nixlore.dev>
References: <233916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233916#issuecomment-1562217158
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also https://github.com/NixOS/nixpkgs/pull/233796

And there is actually a circular dependency going on: `mongoc` -> (optionally) `libmongocrypt` -> `libbson`, so we have to retain libbson in some way.
