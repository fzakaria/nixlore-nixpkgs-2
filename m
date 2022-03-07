From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sile: 0.12.4
Date: Mon, 07 Mar 2022 01:38:13 +0000
Message-ID: <162514.c1060104208@nixpkgs.nixlore.dev>
In-Reply-To: <162514@nixpkgs.nixlore.dev>
References: <162514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162514#issuecomment-1060104208
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's possible something went wrong, I did a bug change a few months ago to increase purity. A bisect would be nice. I've also noticed that wrapLuaProgram* were broken (possibly forever). Which is annoying because many programs wrap LUA_PATH themselves instead of using wrapLuaProgram, which limits the evolution of the software (even better, we should have a hook ?).
