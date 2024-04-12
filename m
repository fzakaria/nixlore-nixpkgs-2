From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start DrRacket on Darwin
Date: Fri, 12 Apr 2024 19:58:42 +0000
Message-ID: <230299.c2052443218@nixpkgs.nixlore.dev>
In-Reply-To: <230299@nixpkgs.nixlore.dev>
References: <230299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230299#issuecomment-2052443218
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a bit further when adding a `libX11` dependency to racket. Now fails with
```
invalid memory reference.  Some debugging context lost
  context...:
   body of "/nix/store/l4aab8bz6wmdy0x80yw02mz748v4xhyl-racket-8.12/share/racket/pkgs/gui-lib/mred/private/wx/gtk/style.rkt"
   body of "/nix/store/l4aab8bz6wmdy0x80yw02mz748v4xhyl-racket-8.12/share/racket/pkgs/gui-lib/mred/private/wx/platform.rkt"
   ```
