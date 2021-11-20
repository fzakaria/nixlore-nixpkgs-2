From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: move llvmPackages to depsHostHost
Date: Sat, 20 Nov 2021 05:05:56 +0000
Message-ID: <146583.c974595436@nixpkgs.nixlore.dev>
In-Reply-To: <146583@nixpkgs.nixlore.dev>
References: <146583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146583#issuecomment-974595436
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, that's really weird. The splicing seems to work fine when changing it to match the surrounding lines (i.e. `valueHostHost = pkgsHostHost.${name} or {};`); @Ericson2314 do you remember why that wasn't done initially?

This is indeed the first actual use of depsHostHost in nixpkgs (!) - according to ce2637c97a1d6c59d29fad62678e5f3c261df59a this type of dependency is very rare, cool :)
