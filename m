From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: drop `hardeningDisable`
Date: Fri, 05 Aug 2022 22:23:53 +0000
Message-ID: <185312.c1207046246@nixpkgs.nixlore.dev>
In-Reply-To: <185312@nixpkgs.nixlore.dev>
References: <185312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185312#issuecomment-1207046246
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalbasit @Mic92 

I think that we're wasting time and effort with `sed`s and patches in `go` for the tests, if it was only a couple of changes/tests it would be fine but what we have currently seems like an outdated mess and not actually useful. We're also not running the tests at all on darwin. I'd like to drop all of it, disable `doCheck` and just add some packages to `passthru.tests` instead.
