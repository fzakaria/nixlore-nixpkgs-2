From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solanum: init at unstable-2020-12-14
Date: Fri, 01 Jan 2021 22:40:39 +0000
Message-ID: <108164.c753399182@nixpkgs.nixlore.dev>
In-Reply-To: <108164@nixpkgs.nixlore.dev>
References: <108164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108164#issuecomment-753399182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review. If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108164` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- solanum
```
----------------------------------------------------------------------
make[3]: Leaving directory '/build/source/extensions'
make[2]: Leaving directory '/build/source/extensions'
Making install in help
make[2]: Entering directory '/build/source/help'
building index files
/nix/store/4l7wsi6h6283194r6fqy1731qxlagq62-bash-4.4-p23/bin/bash: line 4: column: command not found
/nix/store/4l7wsi6h6283194r6fqy1731qxlagq62-bash-4.4-p23/bin/bash: line 4: column: command not found
tr: write error: Broken pipe
ircd: setting up help directory structure
make[2]: Leaving directory '/build/source/help'
Making install in doc
make[2]: Entering directory '/build/source/doc'
mkdir -p /nix/store/ypmpcc53xxld1izhkxfichj6bcc2ppmw-solanum-unstable-2020-12-14/etc
ircd: installing example config files (ircd.conf.example reference.conf)
ircd: installing motd file (ircd.motd)
make[2]: Leaving directory '/build/source/doc'
make[2]: Entering directory '/build/source'
make[3]: Entering directory '/build/source'
make  install-exec-hook
make[4]: Entering directory '/build/source'
rm -f /nix/store/ypmpcc53xxld1izhkxfichj6bcc2ppmw-solanum-unstable-2020-12-14/lib/*.la
rm -f /nix/store/ypmpcc53xxld1izhkxfichj6bcc2ppmw-solanum-unstable-2020-12-14/lib/solanum/modules/*.la
rm -f /nix/store/ypmpcc53xxld1izhkxfichj6bcc2ppmw-solanum-unstable-2020-12-14/lib/solanum/modules/autoload/*.la
rm -f /nix/store/ypmpcc53xxld1izhkxfichj6bcc2ppmw-solanum-unstable-2020-12-14/lib/solanum/modules/extensions/*.la
rm -f /nix/store/ypmpcc53xxld1izhkxfichj6bcc2ppmw-solanum-unstable-2020-12-14/lib/*.dll.a
rm -f /nix/store/ypmpcc53xxld1izhkxfichj6bcc2ppmw-solanum-unstable-2020-12-14/lib/solanum/modules/*.dll.a
rm -f /nix/store/ypmpcc53xxld1izhkxfichj6bcc2ppmw-solanum-unstable-2020-12-14/lib/solanum/modules/autoload/*.dll.a
rm -f /nix/store/ypmpcc53xxld1izhkxfichj6bcc2ppmw-solanum-unstable-2020-12-14/lib/solanum/modules/extensions/*.dll.a
make[4]: Leaving directory '/build/source'
make  install-data-hook
make[4]: Entering directory '/build/source'
test -d /var/lib/solanum/log/solanum || mkdir -p /var/lib/solanum/log/solanum
mkdir: cannot create directory '/var': Permission denied
make[4]: *** [Makefile:921: install-data-hook] Error 1
make[4]: Leaving directory '/build/source'
make[3]: *** [Makefile:834: install-data-am] Error 2
make[3]: Leaving directory '/build/source'
make[2]: *** [Makefile:785: install-am] Error 2
make[2]: Leaving directory '/build/source'
make[1]: *** [Makefile:475: install-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:778: install] Error 2
```
