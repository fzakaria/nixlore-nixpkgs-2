From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babelfish: add meta.platforms
Date: Tue, 12 Jan 2021 22:16:33 +0000
Message-ID: <109178.c759072331@nixpkgs.nixlore.dev>
In-Reply-To: <109178@nixpkgs.nixlore.dev>
References: <109178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109178#issuecomment-759072331
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing: Ideally it should be allowed to set `platforms` multiple times, where each definition restricts the supported set further (so merging by intersection).
