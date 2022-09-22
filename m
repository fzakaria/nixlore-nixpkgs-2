From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.go,pkgsStatic.go: build fails
Date: Thu, 22 Sep 2022 11:14:39 +0000
Message-ID: <191941.c1254878926@nixpkgs.nixlore.dev>
In-Reply-To: <191941@nixpkgs.nixlore.dev>
References: <191941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191941#issuecomment-1254878926
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no musl bootstrap binaries available for the go compiler.
Alpine packaging uses their own bootstrap binaries.
Void packaging runs the upstream glibc bootstrap binaries with [gcompat](https://github.com/Stantheman/gcompat).
