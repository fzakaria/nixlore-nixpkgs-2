From: "pdg137" <pdg137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Macaulay2
Date: Tue, 07 May 2024 06:26:44 +0000
Message-ID: <186823.c2097541336@nixpkgs.nixlore.dev>
In-Reply-To: <186823@nixpkgs.nixlore.dev>
References: <186823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186823#issuecomment-2097541336
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got most of the build to work and described some problems in the above-linked issue. Here's my repository with the build script:

https://github.com/pdg137/macaulay2-build

Unfortunately it fails during the documentation part of the build process due to some `dlopen` issue that I don't know how to debug at all. I'd be happy to hear any suggestions.
