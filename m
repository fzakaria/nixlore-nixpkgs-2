From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: move llvmPackages to depsHostHost
Date: Sat, 05 Nov 2022 12:32:23 +0000
Message-ID: <146583.c1304538091@nixpkgs.nixlore.dev>
In-Reply-To: <146583@nixpkgs.nixlore.dev>
References: <146583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146583#issuecomment-1304538091
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I migrated this PR to use now available `depsHostHost` and target this PR to `staging`. It compiles. But I'm not sure how to test it.
The difference of instantiated drvs are just -- as the source diff -- move 3 drvs from `buildInputs` to `depsHostHost`.
As long as it still compile, I guess it's fine?
