From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sat, 23 Oct 2021 16:37:21 +0000
Message-ID: <119110.c950178199@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-950178199
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added alias `peertube`:
```
 sudo su - peertube -s /bin/sh -c "peertube-env peertube"
```
```

  ___/),.._                           ░P░e░e░r░T░u░b░e░
/'   ,.   ."'._
(     "'   '-.__"-._             ,-
\'='='),  "\ -._-"-.          -"/
      / ""/"\,_\,__""       _" /,-
     /   /                -" _/"/
    /   |    ._\\ |\  |_.".-"  /
   /    |   __\)|)|),/|_." _,."
  /     _."   " ") | ).-""---''--
 (                  "/.""7__-""''
 |                   " ."._--._
 \       \ (_    __   ""   ".,_
  \.,.    \  ""   -"".-"
   ".,_,  (",_-,,,-".-
       "'-,\_   __,-"
             ",)" ")
              /"\-"
            ,"\/
      _,.__/"\/_                     (the CLI for red chocobos)
     / \) "./,  ".
  --/---"---" "-) )---- by Chocobozzz et al.

Usage: peertube [command] [options]

Options:
  -v, --version          output the version number
  -h, --help             display help for command

Commands:
  auth [action]          register your accounts on remote instances to use them with other commands
  upload|up              upload a video
  import-videos|import   import a video from a streaming platform
  watch|w                watch a video in the terminal ✩°｡⋆
  repl                   initiate a REPL to access internals
  plugins|p [action]     manage instance plugins/themes
  redundancy|r [action]  manage instance redundancies
  help [command]         display help for command


  State: no instance selected, commands will require explicit arguments

  Examples:

    $ peertube auth add -u "PEERTUBE_URL" -U "PEERTUBE_USER" --password "PEERTUBE_PASSWORD"
    $ peertube up <videoFile>
    $ peertube watch https://peertube.cpy.re/videos/watch/e8a1af4e-414a-4d58-bfe6-2146eed06d10

```
