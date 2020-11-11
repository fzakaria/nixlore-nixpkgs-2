From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: add MinGW-w64 support
Date: Wed, 11 Nov 2020 11:43:12 +0000
Message-ID: <103358.r528096349@nixpkgs.nixlore.dev>
In-Reply-To: <103358@nixpkgs.nixlore.dev>
References: <103358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103358#pullrequestreview-528096349
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also would be nice, if build with mingwW64Support=true will fail, if can't find suitable compilers etc. 

Regarding closure sizes/dependencies, I suspect it because debug info not stripped, and idk how can be stripped from cross-compiled dlls.
