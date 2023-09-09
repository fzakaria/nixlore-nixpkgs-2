From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry: fix build on x86_64-darwin
Date: Sat, 09 Sep 2023 21:10:31 +0000
Message-ID: <254277.c1712620816@nixpkgs.nixlore.dev>
In-Reply-To: <254277@nixpkgs.nixlore.dev>
References: <254277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254277#issuecomment-1712620816
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now let's just disable deepdiff's tests.
@NixOS/darwin-maintainers Someone has to get rid of the poetry-core patches or we'll have to mark it broken on x86_64-darwin very soon. See https://github.com/NixOS/nixpkgs/pull/244535 for the context.
