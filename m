From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow overriding firefox addon src
Date: Sat, 02 Oct 2021 23:57:52 +0000
Message-ID: <134427.c932835974@nixpkgs.nixlore.dev>
In-Reply-To: <134427@nixpkgs.nixlore.dev>
References: <134427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134427#issuecomment-932835974
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nix build ".#fetchFirefoxAddon.tests.simple"` fails with this change

```
image-search-options-salted-kg1m2jd2cnnx> firefox addon image-search-options-salted-kg1m2jd2cnnx into /nix/store/2n2cw1kq3zpr3csx0y0nnb1lhi1spz5m-image-search-options-salted-kg1m2jd2cnnx
image-search-options-salted-kg1m2jd2cnnx> UnZip 6.00 of 20 April 2009, by Info-ZIP.  Maintained by C. Spieler.  Send
image-search-options-salted-kg1m2jd2cnnx> bug reports using http://www.info-zip.org/zip-bug.html; see README for details.
image-search-options-salted-kg1m2jd2cnnx> Usage: unzip [-Z] [-opts[modifiers]] file[.zip] [list] [-x xlist] [-d exdir]
image-search-options-salted-kg1m2jd2cnnx>   Default action is to extract files in list, except those in xlist, to exdir;
image-search-options-salted-kg1m2jd2cnnx>   file[.zip] may be a wildcard.  -Z => ZipInfo mode ("unzip -Z" for usage).
image-search-options-salted-kg1m2jd2cnnx>   -p  extract files to pipe, no messages     -l  list files (short format)
image-search-options-salted-kg1m2jd2cnnx>   -f  freshen existing files, create none    -t  test compressed archive data
image-search-options-salted-kg1m2jd2cnnx>   -u  update files, create if necessary      -z  display archive comment only
image-search-options-salted-kg1m2jd2cnnx>   -v  list verbosely/show version info       -T  timestamp archive to latest
image-search-options-salted-kg1m2jd2cnnx>   -x  exclude files that follow (in xlist)   -d  extract files into exdir
image-search-options-salted-kg1m2jd2cnnx> modifiers:
image-search-options-salted-kg1m2jd2cnnx>   -n  never overwrite existing files         -q  quiet mode (-qq => quieter)
image-search-options-salted-kg1m2jd2cnnx>   -o  overwrite files WITHOUT prompting      -a  auto-convert any text files
image-search-options-salted-kg1m2jd2cnnx>   -j  junk paths (do not make directories)   -aa treat ALL files as text
image-search-options-salted-kg1m2jd2cnnx>   -U  use escapes for all non-ASCII Unicode  -UU ignore any Unicode fields
image-search-options-salted-kg1m2jd2cnnx>   -C  match filenames case-insensitively     -L  make (some) names lowercase
image-search-options-salted-kg1m2jd2cnnx>   -X  restore UID/GID info                   -V  retain VMS version numbers
image-search-options-salted-kg1m2jd2cnnx>   -K  keep setuid/setgid/tacky permissions   -M  pipe through "more" pager
image-search-options-salted-kg1m2jd2cnnx> See "unzip -hh" or unzip.txt for more help.  Examples:
image-search-options-salted-kg1m2jd2cnnx>   unzip data1 -x joe   => extract all files except joe from zipfile data1.zip
image-search-options-salted-kg1m2jd2cnnx>   unzip -p foo | more  => send contents of foo.zip via pipe into program more
image-search-options-salted-kg1m2jd2cnnx>   unzip -fo foo ReadMe => quietly replace existing ReadMe if archive file newer
```
