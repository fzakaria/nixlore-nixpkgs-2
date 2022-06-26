From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyopenssl fails to build on aarch64-darwin
Date: Sun, 26 Jun 2022 17:31:35 +0000
Message-ID: <175875.c1166595934@nixpkgs.nixlore.dev>
In-Reply-To: <175875@nixpkgs.nixlore.dev>
References: <175875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175875#issuecomment-1166595934
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 both `python310Packages.pyopenssl` and `python39Packages.pyopenssl` build on my macOS m1 machine. Can we remove the broken again?

Edit: Just read your comment above. Makes sense. According to the discussion https://github.com/pyca/pyopenssl/issues/873 it is not yet quite clear what the root problem is.
