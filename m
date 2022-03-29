From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sile: 0.12.4
Date: Tue, 29 Mar 2022 22:15:49 +0000
Message-ID: <162514.c1082423203@nixpkgs.nixlore.dev>
In-Reply-To: <162514@nixpkgs.nixlore.dev>
References: <162514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162514#issuecomment-1082423203
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One recent good fix  is the increase in purity, i.e., lua stops looking for files in /usr/lib. 
That being said I know that the LUA_PATH hook is still kinda broken. And I think wrapLuaProgram too. I would appreciate some help in that sector, especially adding tests.
