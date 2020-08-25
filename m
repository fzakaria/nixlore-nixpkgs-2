From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Tests broken in master and staging
Date: Tue, 25 Aug 2020 07:43:08 +0000
Message-ID: <96197.c679861445@nixpkgs.nixlore.dev>
In-Reply-To: <96197@nixpkgs.nixlore.dev>
References: <96197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96197#issuecomment-679861445
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, the latest breakage was due to some meson bump which failed to properly update some references in the binaries rpath, thus introducing unwanted dependencies.

This should however be fixed in staging, I'm not sure what's popping up now here. Will take a look today.
