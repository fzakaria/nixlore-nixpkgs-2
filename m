From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `nixosOptionsDoc`: add `markdownByDefault`, error handling
Date: Mon, 14 Nov 2022 17:58:14 +0000
Message-ID: <200646.c1314157809@nixpkgs.nixlore.dev>
In-Reply-To: <200646@nixpkgs.nixlore.dev>
References: <200646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200646#issuecomment-1314157809
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems innocuous enough, but note that this is pretty much what we wanted to eventually get to with what is now `allowDocBook = false` and were argued out of doing: [#189318 (comment)](https://github.com/NixOS/nixpkgs/pull/189318#issuecomment-1242413669)

For now this is just to to support a new use case, which can leapfrog the migration.
NixOS has more requirements. It's harder to change, but has a greater impact :)
