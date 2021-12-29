From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audacity: 3.0.2 -> 3.1.3
Date: Wed, 29 Dec 2021 01:33:10 +0000
Message-ID: <152273.c1002353853@nixpkgs.nixlore.dev>
In-Reply-To: <152273@nixpkgs.nixlore.dev>
References: <152273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152273#issuecomment-1002353853
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $ ./result/bin/audacity
> ./result/bin/audacity: error while loading shared libraries: lib-uuid.so: cannot open shared object file: No such file or directory
> ```

For that I'd look at the output of `ldd ./result/bin/audacity`
