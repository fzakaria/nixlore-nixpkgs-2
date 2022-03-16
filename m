From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Separate static libraries to dev outputs automatically
Date: Wed, 16 Mar 2022 13:09:40 +0000
Message-ID: <164141.c1069110225@nixpkgs.nixlore.dev>
In-Reply-To: <164141@nixpkgs.nixlore.dev>
References: <164141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164141#issuecomment-1069110225
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haskell packages are another big source of static libraries.
IIRC the haskell libraries are statically linked even if the resulting binaries are not (dynamically linked against C libraries), so this seems another waste of space.
