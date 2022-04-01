From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go, buildGoModule, buildGoPackage: default to 1.18
Date: Fri, 01 Apr 2022 23:13:56 +0000
Message-ID: <164320.c1086405144@nixpkgs.nixlore.dev>
In-Reply-To: <164320@nixpkgs.nixlore.dev>
References: <164320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164320#issuecomment-1086405144
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing some build failures due to our outdated `stdenv` on `x86_64-darwin`, missing `_SecTrustEvaluateWithError` and `_utimensat` (so far). 

`go` upstream stated >= 10.13 stdenv was required with 1.17 but didn't end up being a problem for us, seems it is required for some packages with 1.18.
