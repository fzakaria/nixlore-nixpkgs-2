From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Mon, 23 Nov 2020 16:41:27 +0000
Message-ID: <104658.c732280234@nixpkgs.nixlore.dev>
In-Reply-To: <104658@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#issuecomment-732280234
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you share the way to test this branch ?  
My current config:
```
  i18n = {
     inputMethod = {
       enabled = "fcitx";
       fcitx.engines = with pkgs.fcitx-engines; [
         # mozc  # broken
         table-other # for arabic
         table-extra # for arabic
         # hangul
         m17n
     ];
     };
   };
```
Is it enough to set  `i18n.inputMethod.package = ` ?
```
