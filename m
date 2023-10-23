From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add updater script for `xorg.*` packages
Date: Mon, 23 Oct 2023 06:26:13 +0000
Message-ID: <207978.c1774511511@nixpkgs.nixlore.dev>
In-Reply-To: <207978@nixpkgs.nixlore.dev>
References: <207978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207978#issuecomment-1774511511
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's tedious to update these packages

Yeah, but how often do you need to do this? Most of the packages have not changed substantially in 20 years.

> The autogeneration script injects questionable and outdated things li
> It uses custom builder.sh we probably don't need any more.

Then update the script, I guess.

> It has massive overrides file

So does `haskellPackages`, why do you think this is a problem?

> Most packages have no maintainer assigned

Because, again, most of the X.org software have not changed in ages: there's not much to maintain...
