From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Two CoreFoundations lead to redefinition errors
Date: Thu, 22 Sep 2022 16:13:37 +0000
Message-ID: <189687.c1255251125@nixpkgs.nixlore.dev>
In-Reply-To: <189687@nixpkgs.nixlore.dev>
References: <189687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189687#issuecomment-1255251125
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this because https://github.com/NixOS/nixpkgs/pull/191235 was merged into `staging`. To me, it's still ugly that two copies of `CoreFoundation` can exist on the include path, but I don't have a viable alternative and the  underlying problem is now resolved.
