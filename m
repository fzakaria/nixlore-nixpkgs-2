From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lispPackages_new.cl-freetype2: Fix freetype native dependency
Date: Tue, 18 Oct 2022 11:20:43 +0000
Message-ID: <195378.c1282226713@nixpkgs.nixlore.dev>
In-Reply-To: <195378@nixpkgs.nixlore.dev>
References: <195378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195378#issuecomment-1282226713
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> The package compiles fine on x86_64-linux, didn't try it though.
>> 
>> I see some packages build failures with `nixpkgs-review` and I'm not aware of the state of lispPackages_new, but given the name I suppose it's a work in progress?
>
>See https://github.com/NixOS/nixpkgs/issues/155851 which I think is relevant. Afaict it's WIP and intended to relpace lispPackages.

I think it is also a bit more trusting towards Quicklisp, which allows it to has everything upstream has (even if some binary deps are missing) unlike lispPackages which needs things to somewhat work even to generate an expression. So instead of only declaring a subset of working things (some more would work if we tried), it declares all the things and some are broken.
