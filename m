From: "OneDeuxTriSeiGo" <OneDeuxTriSeiGo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib: add strings.toIntBase10 to parse zero-padded strings
Date: Tue, 05 Jul 2022 13:35:37 +0000
Message-ID: <173949.c1175069103@nixpkgs.nixlore.dev>
In-Reply-To: <173949@nixpkgs.nixlore.dev>
References: <173949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173949#issuecomment-1175069103
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A number prefixed by a `0` can be octal, whereas `strings.toInt` operates in base 10, so I don't think we should just assume this to be the correct interpretation by default. An evaluation error is much better than, say, downtime because your file permissions are all wonky.
> 
> A new function with a name such as `string.toIntBase10` would not suffer from such an ambiguity, so that's what we should do.

This works with me. I'll get this updated ~~tonight then.~~ ASAP.
