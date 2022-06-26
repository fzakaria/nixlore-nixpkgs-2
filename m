From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyopenssl fails to build on aarch64-darwin
Date: Sun, 26 Jun 2022 17:39:42 +0000
Message-ID: <175875.c1166597815@nixpkgs.nixlore.dev>
In-Reply-To: <175875@nixpkgs.nixlore.dev>
References: <175875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175875#issuecomment-1166597815
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 both `python310Packages.pyopenssl` and `python39Packages.pyopenssl` build on my macOS m1 machine. Can we remove the broken again?

No, please read his comment more closely. The issue is that some applications that use it depend on functions that are broken on aarch64-darwin, not that the package doesn't build.
