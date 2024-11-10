From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchYarnDeps doesn't support v2 (YAML) lockfiles
Date: Sun, 10 Nov 2024 09:35:22 +0000
Message-ID: <254369.c2466660537@nixpkgs.nixlore.dev>
In-Reply-To: <254369@nixpkgs.nixlore.dev>
References: <254369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254369#issuecomment-2466660537
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@szlend thanks for the pointer. I'm not to familiar with the whole javascript ecosystem and its unclear to me what you mean with "just copy what we did for pnpm".. Doesn't this PR just use the `package.json` ? How would we apply this to yarn and the problem with a new version of `yarn.lock`? Or do you propose we use an upstream `package.json` file instead of a `yarn.lock`?
