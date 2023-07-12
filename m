From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourage/prohibit inheriting from package sets in callPackage
Date: Wed, 12 Jul 2023 21:56:42 +0000
Message-ID: <204303.c1633262005@nixpkgs.nixlore.dev>
In-Reply-To: <204303@nixpkgs.nixlore.dev>
References: <204303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204303#issuecomment-1633262005
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> until custom arguments have an adequate replacement of its use cases

What can `callPackage _ { /* non-empty */ }` do that `(callPackage _ { }).override` cannot?

Missing arguments are the only thing I can think of, and the easy workaround is to add `? throw "missing"`.
