From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia: mark julia_10-bin as insecure
Date: Tue, 18 May 2021 12:01:56 +0000
Message-ID: <123463.c843109463@nixpkgs.nixlore.dev>
In-Reply-To: <123463@nixpkgs.nixlore.dev>
References: <123463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123463#issuecomment-843109463
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue 18 May 2021, Michael Raskin wrote:
> 
> The idea is that it ships libgit2 and just replacing it with a symlink to a fixed version will break everything?

Not sure about “everything”, but the standard library would need backports to work as intended [1]. My impression is that they are holding off on this upstream as it is not certain if the `release-1.0` branch will simply be dropped in favour of a new LTS branch.

[1]: https://github.com/JuliaLang/julia/pull/40178
