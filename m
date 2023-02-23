From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] molly-guard: Reduce closure size by stripping unneeded dependeicies
Date: Thu, 23 Feb 2023 01:13:37 +0000
Message-ID: <217740.c1441100151@nixpkgs.nixlore.dev>
In-Reply-To: <217740@nixpkgs.nixlore.dev>
References: <217740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217740#issuecomment-1441100151
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about changing `dpkg-deb -x "$src" .` to `dpkg-deb -x "$src" "$out"`, that way `env-vars` won't be there in the first place.
