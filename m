From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] bash: default to 5
Date: Mon, 02 Aug 2021 06:52:33 +0000
Message-ID: <131681.c890769867@nixpkgs.nixlore.dev>
In-Reply-To: <131681@nixpkgs.nixlore.dev>
References: <131681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131681#issuecomment-890769867
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found 2 previous attempt and one person suggested a solution
https://github.com/NixOS/nixpkgs/pull/108101

second attempt is older and just like mine so far
https://github.com/NixOS/nixpkgs/pull/53687

I'm trying the fix documented in the first link. In bash 5 the behavior of `read -N 0` has changed and that was not documented anywhere. I'm testing this on local, I will push the commit after.
