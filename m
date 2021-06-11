From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS-rebuild now copies entire build closure when targeting remote hosts
Date: Fri, 11 Jun 2021 07:54:57 +0000
Message-ID: <126525.c859363948@nixpkgs.nixlore.dev>
In-Reply-To: <126525@nixpkgs.nixlore.dev>
References: <126525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126525#issuecomment-859363948
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not entirely sure how #119540 introduced this behaviour. The only thing I added there was a function allowing flakes to be built remotely. Copying results to the target host was not touched in that PR.
