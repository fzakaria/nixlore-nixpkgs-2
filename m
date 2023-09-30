From: "PAI5REECHO" <PAI5REECHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] davinci-resolve: 18.5.1 -> 18.6.2; add studio variant; various improvements
Date: Sat, 30 Sep 2023 23:39:50 +0000
Message-ID: <255577.c1741883006@nixpkgs.nixlore.dev>
In-Reply-To: <255577@nixpkgs.nixlore.dev>
References: <255577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255577#issuecomment-1741883006
X-GitHub-Login: PAI5REECHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR doesn't launch the app for me when I run it on my machine:
```
$ mkdir -p ~/.local/share/DaVinciResolve/license/
$ env NIXPKGS_ALLOW_UNFREE=1 nix run --impure 'github:NixOS/nixpkgs?ref=pull/255577/head#davinci-resolve-studio'
ActCCMessage Already in Table: Code= c005, Mode= 13, Level=  1, CmdKey= -1, Option= 0
ActCCMessage Already in Table: Code= c006, Mode= 13, Level=  1, CmdKey= -1, Option= 0
ActCCMessage Already in Table: Code= c007, Mode= 13, Level=  1, CmdKey= -1, Option= 0
ActCCMessage Already in Table: Code= 2282, Mode=  0, Level=  0, CmdKey= 8, Option= 0
PnlMsgActionStringAdapter Already in Table: Code= 615e, Mode=  0, Level=  0, CmdKey= -1, Option= 0
log4cxx: No appender could be found for logger (BtCommon).
log4cxx: Please initialize the log4cxx system properly.
18.6.0.0009 Linux/Clang x86_64
Main thread starts: 8E48D100
log4cxx: setFile(./logs/rollinglog.txt,true) call failed.
log4cxx: IO Exception : status code = 30
0x7f8f8e48d100 | Undefined            | INFO  | 2023-09-30 23:47:18,496 | --------------------------------------------------------------------------------
log4cxx: No output stream or file set for the appender named [RollLogAppender].
0x7f8f8e48d100 | Undefined            | INFO  | 2023-09-30 23:47:18,496 | Loaded log config from /home/me/.local/share/DaVinciResolve/configs/log-conf.xml
0x7f8f8e48d100 | Undefined            | INFO  | 2023-09-30 23:47:18,496 | --------------------------------------------------------------------------------
```
