From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: enable on darwin
Date: Sat, 03 Oct 2020 18:14:05 +0000
Message-ID: <91637.c703143229@nixpkgs.nixlore.dev>
In-Reply-To: <91637@nixpkgs.nixlore.dev>
References: <91637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91637#issuecomment-703143229
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI elinks is now insecure because it depends on spidermonkey_37 which is insecure now (ever since https://github.com/NixOS/nixpkgs/commit/5ad43894f2af987ac02ea2a6c8bb9e5f4e49068d ). Switch to w3m should be no problem at all and produce almost identical results (either lynx, w3m or elinks are used for generating manual.txt out of manual.html). PR: https://github.com/NixOS/nixpkgs/pull/99497
