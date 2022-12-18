From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readline: default to readline81 instead of readline6
Date: Sun, 18 Dec 2022 19:57:23 +0000
Message-ID: <151090.c1356864153@nixpkgs.nixlore.dev>
In-Reply-To: <151090@nixpkgs.nixlore.dev>
References: <151090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151090#issuecomment-1356864153
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`clisp` does not support readline8:
```
*** - FFI::FIND-FOREIGN-VARIABLE: foreign variable
  #<FOREIGN-VARIABLE "rl_readline_state" #x00007FFFF7FBC640> does not have
  the required size or alignment
```
Proposed fix as https://github.com/NixOS/nixpkgs/pull/206745
