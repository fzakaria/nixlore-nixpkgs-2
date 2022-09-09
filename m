From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.acme.certs fails to renew certs if email has changed.
Date: Fri, 09 Sep 2022 13:36:44 +0000
Message-ID: <190493.c1241985472@nixpkgs.nixlore.dev>
In-Reply-To: <190493@nixpkgs.nixlore.dev>
References: <190493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190493#issuecomment-1241985472
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a possible fix here: https://github.com/NixOS/nixpkgs/commit/904276066ba98811ef755ea29f512f1240ff2db8

It definitely isn't production ready because we remove the hardcoded domain but unblocked me. Maybe we can just use a `*` as there should only be one domain per account hash? Or we just do the API URL mangling that I presume is where this comes from.
