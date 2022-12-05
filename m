From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGo{module,package}: do not build with verbose flags
Date: Mon, 05 Dec 2022 10:01:54 +0000
Message-ID: <204497.c1337060431@nixpkgs.nixlore.dev>
In-Reply-To: <204497@nixpkgs.nixlore.dev>
References: <204497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204497#issuecomment-1337060431
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe move `-v` behind NIX_DEBUG?

Sure I can implement this but I first want to understand where `-v` is actually useful for the nixpkgs usecase. All I see is that it prints the go modules that it builds. When is this useful for packaging?
