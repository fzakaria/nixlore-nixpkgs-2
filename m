From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs with nativecomp fails to build
Date: Fri, 10 Dec 2021 21:53:02 +0000
Message-ID: <150085.c991326372@nixpkgs.nixlore.dev>
In-Reply-To: <150085@nixpkgs.nixlore.dev>
References: <150085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150085#issuecomment-991326372
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis You should probably add something along the lines of `meta.broken = version < 18 && nativeComp` then for the next traveler who finds this (:
