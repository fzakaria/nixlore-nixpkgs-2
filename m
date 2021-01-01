From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5_4: add readline support
Date: Fri, 01 Jan 2021 18:06:57 +0000
Message-ID: <107885.c753358680@nixpkgs.nixlore.dev>
In-Reply-To: <107885@nixpkgs.nixlore.dev>
References: <107885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107885#issuecomment-753358680
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also, during my testing I had no problems with setting `enableParallelBuilding` to `true`. Do you want me to set that as well while we are at it?
>
> I'm not opposed to that +1 (might be good to double-check it doesn't introduce unreproducability `with nix-build '<nixpkgs>' -A lua5_4 --check`)

I have pushed another commit, that enables it, after a `nix-build -A lua5_4 --check` worked out fine. Keep in mind that this causes a larger rebuild of all lua dependant packages.
