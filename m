From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc should be patched to look for /etc/protocols in /nix/store
Date: Thu, 01 Jul 2021 05:44:09 +0000
Message-ID: <124401.c871938905@nixpkgs.nixlore.dev>
In-Reply-To: <124401@nixpkgs.nixlore.dev>
References: <124401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124401#issuecomment-871938905
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wow; I spent time trying to dig through the glibc code @Mic92 -- intense.
> The getproto code is very macro heavy

The glibc code quality is quite bad. Mainly because of one former long-term maintainer. `gcc -E` helps to expand/understand macros.
