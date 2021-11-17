From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iterm2 does not build on aarch64-darwin
Date: Wed, 17 Nov 2021 12:00:18 +0000
Message-ID: <146337.c971512633@nixpkgs.nixlore.dev>
In-Reply-To: <146337@nixpkgs.nixlore.dev>
References: <146337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146337#issuecomment-971512633
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @samuela,

Unfortunately, it was/is not possible to build item in a pure and reproducible way from source because it depends on your installed Xcode toolchain. It is therefore not an ideal candidate for nixpkgs and I didn't update the version of it either.

Do you see any benefit in having iterm2 in nixpkgs compared to just downloading it from their website?
