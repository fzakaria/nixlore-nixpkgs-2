From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ghcjs.ghcWithPackages` fails with "error: value is a path while a set was expected" for certain packages
Date: Tue, 08 Feb 2022 11:55:48 +0000
Message-ID: <158600.c1032527478@nixpkgs.nixlore.dev>
In-Reply-To: <158600@nixpkgs.nixlore.dev>
References: <158600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158600#issuecomment-1032527478
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe `withPackages` is just not supported for `ghcjs` at all, `base` is a pseudo package and will just be reuse the bundled one. Have you been able to use any package that is *not* bundled with GHC?

cc @dfordivam
