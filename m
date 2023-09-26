From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage / fetch-npm-deps runs into rate limiting
Date: Tue, 26 Sep 2023 10:31:43 +0000
Message-ID: <256873.c1735268121@nixpkgs.nixlore.dev>
In-Reply-To: <256873@nixpkgs.nixlore.dev>
References: <256873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256873#issuecomment-1735268121
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I ran into the same issue. Seems to happen on our home connection (12mbps) but not on our server's connection (gigabit).

I wonder if this is a "too many concurrent connections" issue rather than "too many consecutive requests"?
