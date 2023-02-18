From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `authenticator-4.1.6`: Failed to retrieve template child
Date: Sat, 18 Feb 2023 21:54:39 +0000
Message-ID: <216770.c1435777335@nixpkgs.nixlore.dev>
In-Reply-To: <216770@nixpkgs.nixlore.dev>
References: <216770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216770#issuecomment-1435777335
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We’re not building from `main`, we’re building from `5-alpha1`. I’m gonna check if we can just bump the version in `Cargo.lock` to `0.5.5` and leave it at that.
