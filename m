From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dendrite: 0.8.4 -> 0.8.5
Date: Sat, 14 May 2022 07:10:46 +0000
Message-ID: <172988.c1126660252@nixpkgs.nixlore.dev>
In-Reply-To: <172988@nixpkgs.nixlore.dev>
References: <172988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172988#issuecomment-1126660252
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the new documentation, global.database.connection_string is [suggested for monolith deployment](https://matrix-org.github.io/dendrite/installation/configuration#database-connections). Is it possible to have this option define along side the API-specific ones, since each has a default?

The shorthand is only for postgresql based deployments, not suitable for sqlite ones. Defining both won't work as api specific ones overrides the global one.
