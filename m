From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mariadb: support multiple versions
Date: Tue, 15 Mar 2022 12:45:15 +0000
Message-ID: <149684.c1067945649@nixpkgs.nixlore.dev>
In-Reply-To: <149684@nixpkgs.nixlore.dev>
References: <149684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149684#issuecomment-1067945649
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR removed the `mysqlVersion` passthru, which gives the correspondence between a mariadb database version and the mysql one. The information is quite important in many programs (and in php in particular), is it possible to put it back?
