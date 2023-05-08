From: "Joshua-Mastachi" <Joshua-Mastachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lilypond build may need FONTCONFIG configuration
Date: Mon, 08 May 2023 23:34:27 +0000
Message-ID: <209525.c1539192894@nixpkgs.nixlore.dev>
In-Reply-To: <209525@nixpkgs.nixlore.dev>
References: <209525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209525#issuecomment-1539192894
X-GitHub-Login: Joshua-Mastachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello!
I was wondering if this was fixed.
I'm trying to replace my previous Homebrew setup with Nix since i was having problems Homebrew on MacOS Mojave.
I tried intalling both `lilypond` and `lilypond-with-fonts`, but both of them give me errors like this one:
```
GNU LilyPond 2.24.1 (running Guile 2.2)
Fontconfig error: Cannot load default config file: No such file: (null)
Fontconfig error: Cannot load default config file: No such file: (null)
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
Fontconfig error: No writable cache directories
warning: cannot find fontconfig default config, skipping.
Fontconfig error: No writable cache directories
Usage: lilypond [OPTION]... FILE...

Typeset music and/or produce MIDI from FILE.

LilyPond produces beautiful music notation.
For more information, see https://lilypond.org

Options:
  -f, --formats=FORMATs            dump FORMAT,...  Also as separate options:
      --pdf                        generate PDF files (default)
      --svg                        generate SVG files
      --png                        generate PNG files
      --ps                         generate PostScript files
  -E, --eps                        generate Encapsulated PostScript files
  -O, --pspdfopt=KEY               set ps/pdf optimization to KEY, which is either
                                     'size' (default), 'TeX', or 'TeX-GS'
  -d, --define-default=SYM[=VAL]   set Scheme option SYM to VAL (default: '#t')
  -d, --define-default=no-SYM      set Scheme option SYM to '#f'
  -d, --define-default=help        show help for Scheme options
  -e, --evaluate=EXPR              evaluate scheme code
  -h, --help                       show this help and exit
  -H, --header=FIELD               dump \header field FIELD to file
                                     named BASENAME.FIELD
  -I, --include=DIR                append DIR to search path
  -i, --init=FILE                  use FILE as init file
  -j, --jail=USER,GROUP,JAIL,DIR   chroot to JAIL, become USER:GROUP
                                     and cd into DIR
  -l, --loglevel=LOGLEVEL          print log messages according to LOGLEVEL,
                                     which is either NONE, ERROR, WARNING,
                                     BASIC, PROGRESS, INFO (default), or DEBUG
  -o, --output=FILE                write output to FILE (suffix will be added)
                                     or to FOLDER, in which case the file name
                                     will be taken from the input file.
      --relocate                   (ignored)
  -s, --silent                     no progress, only error messages
                                     (equivalent to --loglevel=ERROR)
  -v, --version                    show version number and exit
  -V, --verbose                    be verbose (equivalent to --loglevel=DEBUG)
  -w, --warranty                   show warranty and copyright

You found a bug? Please read https://lilypond.org/bug-reports.html
```
Metadata:
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.15.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 ```
