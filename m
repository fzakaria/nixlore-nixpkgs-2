From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS modules: chmod leaves opportunity to leak secrets
Date: Sat, 01 May 2021 07:49:34 +0000
Message-ID: <121293.c830573829@nixpkgs.nixlore.dev>
In-Reply-To: <121293@nixpkgs.nixlore.dev>
References: <121293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121293#issuecomment-830573829
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would say that `mkdir` followed by `chmod` is usually not problematic because no files will be created in between the two operations. However, it might be better style to use `mkdir -m` or `install -dm`.

@mohe2015 Can you elaborate on what your :-1: means?
