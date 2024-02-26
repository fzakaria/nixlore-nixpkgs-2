From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchYarnDeps doesn't support v2 (YAML) lockfiles
Date: Mon, 26 Feb 2024 20:45:40 +0000
Message-ID: <254369.c1965236259@nixpkgs.nixlore.dev>
In-Reply-To: <254369@nixpkgs.nixlore.dev>
References: <254369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254369#issuecomment-1965236259
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a sizable chunk of users still on nix 2.3. I don't see a good reason to break eval for them. And if it has to be polyfilled anyway, then we don't even need to wait for the PR merge to do so.
