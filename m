From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx: fix tests on darwin
Date: Sat, 12 Mar 2022 00:18:57 +0000
Message-ID: <163715.c1065709004@nixpkgs.nixlore.dev>
In-Reply-To: <163715@nixpkgs.nixlore.dev>
References: <163715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163715#issuecomment-1065709004
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only problem is that it will now fail when port 7777 is occupied for example when parallel building sphinx for two python versions.
