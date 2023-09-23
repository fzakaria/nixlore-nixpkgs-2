From: "orangecms" <orangecms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildNpmPackage / fetch-npm-deps runs into rate limiting
Date: Sat, 23 Sep 2023 11:17:53 +0000
Message-ID: <256873.c1732285866@nixpkgs.nixlore.dev>
In-Reply-To: <256873@nixpkgs.nixlore.dev>
References: <256873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256873#issuecomment-1732285866
X-GitHub-Login: orangecms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addendum:
Currently, one would see "unknown error", either with a request that GitHub rejected or partial file transfer.
I have hacked around a bit in the Rust code to figure out the actual error. I may file some PRs to improve the feedback, not too soon though. :)
