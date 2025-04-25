From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchYarnDeps doesn't support v2 (YAML) lockfiles
Date: Fri, 25 Apr 2025 13:08:22 +0000
Message-ID: <254369.c2830386481@nixpkgs.nixlore.dev>
In-Reply-To: <254369@nixpkgs.nixlore.dev>
References: <254369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254369#issuecomment-2830386481
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that https://github.com/NixOS/nixpkgs/pull/399404 has landed, you can use `yarn-berry.fetchYarnBerryDeps` instead for v2 lockfiles.
