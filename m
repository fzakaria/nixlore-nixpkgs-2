From: "nmeum" <nmeum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.go: build fails
Date: Thu, 22 Dec 2022 13:22:26 +0000
Message-ID: <196111.c1362835253@nixpkgs.nixlore.dev>
In-Reply-To: <196111@nixpkgs.nixlore.dev>
References: <196111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196111#issuecomment-1362835253
X-GitHub-Login: nmeum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With the exception of [a single libucontext-related patch](https://gcc.gnu.org/pipermail/gcc-patches/2022-December/608793.html) all of our patches have been upstreamed.

FYI: This patch has now also been [merged upstream](https://github.com/golang/gofrontend/commit/ecc2a2e70e44fa76a75b12d0893bc1702b72a1b4). I am presently not aware of any remaining gccgo compatibility issues with musl 1.2.3 for basic usage (i.e. bootstrapping Google Go). Let me know if you run into any issues with musl and gccgo on nixos.
