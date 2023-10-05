From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: SiriKali
Date: Thu, 05 Oct 2023 13:03:40 +0000
Message-ID: <214950.c1748858054@nixpkgs.nixlore.dev>
In-Reply-To: <214950@nixpkgs.nixlore.dev>
References: <214950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214950#issuecomment-1748858054
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am still a bit confused about the whole "This package is not available on any platform." thing. 

It looks like the package maintainer forgot to set `meta.platforms` to anything, that's why it shows that. I might open a PR which sets the supported platforms, once I get home.
