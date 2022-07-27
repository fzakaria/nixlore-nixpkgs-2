From: "eddsteel" <eddsteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsMacport 27.2-8.3 -> 28.1-9.0
Date: Wed, 27 Jul 2022 03:18:59 +0000
Message-ID: <173317.c1196219451@nixpkgs.nixlore.dev>
In-Reply-To: <173317@nixpkgs.nixlore.dev>
References: <173317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173317#issuecomment-1196219451
X-GitHub-Login: eddsteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased and added a colon. Not sure what's happening with OfBorg but here's my local output:

```
nixpkgs edd$ git show -q
commit 05871e382dcc348a79be615de09b896d19e7cfef (HEAD -> emacs-macport-9.0)
Date:   Mon May 16 14:55:09 2022 -0700

    emacsMacport: 27.2-8.3 -> 28.1-9.0
    
    - https://www.gnu.org/software/emacs/news/NEWS.28.1
    - https://bitbucket.org/mituharu/emacs-mac/commits/5a223c7f2ef4c31abbd46367b6ea83cd19d30aa7#chg-ChangeLog.3
nixpkgs edd$ nix-build -A emacsMacport &>/dev/null
nixpkgs edd$ ls -l result
lrwxr-xr-x 1 edd staff 62 Jul 26 20:16 result -> /nix/store/l8yijxxxmkh2cvhr2cwhhcv1vqxlgzgy-emacs-mac-28.1-9.0
nixpkgs edd$ emacsclient -e '(emacs-version)'
"GNU Emacs 28.1 (build 1, x86_64-apple-darwin21.2.0, Carbon Version 165 AppKit 2113.2)\n of 2022-07-20"
```
