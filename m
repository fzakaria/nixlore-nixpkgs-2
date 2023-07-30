From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc: 0.38.0 -> 1.0.0
Date: Sun, 30 Jul 2023 00:26:02 +0000
Message-ID: <246116.c1656978998@nixpkgs.nixlore.dev>
In-Reply-To: <246116@nixpkgs.nixlore.dev>
References: <246116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246116#issuecomment-1656978998
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there are some optimizations possible, according to the [Dockerfile](https://github.com/matrix-org/matrix-appservice-irc/blob/1.0.0/Dockerfile#L34-L40) once the project is built, only `./lib/`, `./public/` (for the widget), `package.json`, `app.js` and `config.schema.yml` are needed.

ps.
do we need to add `libfreebindfree.so` too?
