From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hedgedoc: 1.9.0 -> 1.9.4
Date: Sat, 23 Jul 2022 23:11:02 +0000
Message-ID: <178129.c1193202198@nixpkgs.nixlore.dev>
In-Reply-To: <178129@nixpkgs.nixlore.dev>
References: <178129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178129#issuecomment-1193202198
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The build phase uses npm commands.

`yarn build` is an alias to `yarn run build` and both commands just run the build script. Also building the sqlite3 extension is also the same. Something is wrong with building hedgedoc itself or webpack.
