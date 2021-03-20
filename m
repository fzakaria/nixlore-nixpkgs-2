From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yq-go: add simple test
Date: Sat, 20 Mar 2021 15:04:00 +0000
Message-ID: <117005.c803371311@nixpkgs.nixlore.dev>
In-Reply-To: <117005@nixpkgs.nixlore.dev>
References: <117005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117005#issuecomment-803371311
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made this also to clear up this confusion. `make installcheck` is part of standard automake installation processes. Should we augment `installCheckPhase`/`postInstallCheck` or instead create passthru tests that ofborg will run and report on? Passthru is more structured with individual tests, while hydra will simply fail the build if `installCheck` fails.
