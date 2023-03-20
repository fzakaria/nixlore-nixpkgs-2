From: "rafal1137" <rafal1137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: etlegacy
Date: Mon, 20 Mar 2023 18:16:17 +0000
Message-ID: <101187.c1476720797@nixpkgs.nixlore.dev>
In-Reply-To: <101187@nixpkgs.nixlore.dev>
References: <101187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101187#issuecomment-1476720797
X-GitHub-Login: rafal1137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi guys
Based on @ashleyghooper gist I did compiled using NixOS VM Machine it runs fine but there a small quirks there
```
0 ^2ET Legacy 2.81-dirty linux-x86_64 Jan  1 1980
       0 Zone megs: 64
       0 INFO: fs_game now defaults to 'legacy' mod instead of 'etmain'
       0 ----- Initializing Filesystem --
       0 Current working directory:
       0     /nix/store/0hfmshwxvwjf67j90x07r8ky0pridghi-etlegacy-x86_64-2.81.1
```

Date is not set correctly it is set to beginning of the time :D
Also does `nix-build` ignores manually set env variables ?
