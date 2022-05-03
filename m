From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calamares Installer: include config in package
Date: Tue, 03 May 2022 20:23:58 +0000
Message-ID: <171422.c1116557698@nixpkgs.nixlore.dev>
In-Reply-To: <171422@nixpkgs.nixlore.dev>
References: <171422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171422#issuecomment-1116557698
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would make more sense to not have a configuration in by default, since if a person wants to use the `calamares` package for their own distro, they should probably create a package similar to `calamares-nixos-extensions` that contains the configs a branding for their distro. Also I'm not opposed to adding a default configuration, but since it's not part of upstream calamares' build by default, I'm not too enthusiastic about adding more custom patches to the base package. Maybe it would make more sense to have `calamares-nixos` have `calamares-nixos-extensions` as a depencency or something similar? That way someone could install that one packages, test and see how it works, and then make their own based off of that
