From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use buildDotnetModule for .NET packages
Date: Wed, 17 Nov 2021 19:42:31 +0000
Message-ID: <146257.c971913844@nixpkgs.nixlore.dev>
In-Reply-To: <146257@nixpkgs.nixlore.dev>
References: <146257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146257#issuecomment-971913844
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for creating this list! I have a few additions:

* `pkgs/development/tools/misc/netcoredbg` already uses `buildDotnetModule`: https://github.com/NixOS/nixpkgs/blob/354ff094e42e16055d4b2a3624c2928d7fc02bd4/pkgs/development/tools/misc/netcoredbg/default.nix#L52.
* `pkgs/servers/jackett` could be added to it as well, see https://github.com/NixOS/nixpkgs/pull/144563.
* `pkgs/development/dotnet-modules/python-language-server` has an open PR: https://github.com/NixOS/nixpkgs/pull/144165.

Also, I use she/her pronouns :)
