From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Mathematica: refactored
Date: Mon, 09 May 2022 20:53:23 +0000
Message-ID: <172136.c1121570726@nixpkgs.nixlore.dev>
In-Reply-To: <172136@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136#issuecomment-1121570726
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like ofborg-eval is failing: https://gist.github.com/GrahamcOfBorg/fc64544580c186bbc8e058f83204c22b

I saw that too. The failure seems to be on `compareVersions` with error `cannot compare a list with a list`. What does it mean? It works locally.
