From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsStatic` shouldn't imply musl.
Date: Mon, 17 Oct 2022 03:31:03 +0000
Message-ID: <196329.c1280231861@nixpkgs.nixlore.dev>
In-Reply-To: <196329@nixpkgs.nixlore.dev>
References: <196329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196329#issuecomment-1280231861
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah that's a good point, in practice static binaries using glibc tend to be statically linked against their libraries *except* for glibc. It's still a usecase that is covered better by having a package set, rather than overriding the specific package you want to have static binaries for.
