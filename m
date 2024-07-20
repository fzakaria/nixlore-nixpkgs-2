From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchpatch2` allows lengths of commit hashes to change
Date: Sat, 20 Jul 2024 07:15:45 +0000
Message-ID: <257446.c2240976194@nixpkgs.nixlore.dev>
In-Reply-To: <257446@nixpkgs.nixlore.dev>
References: <257446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257446#issuecomment-2240976194
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Git auto scales the commit length depending on the amount of commits so that should be the issue
> 
> https://github.com/orgs/community/discussions/12531
> 
> `?full_index=1`

GitLab doesn’t support `?full_index=1`, but using `.diff` instead of `.patch` appears to have a similar effect.
