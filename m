From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix chicken packages 5.chicken eggs darwin
Date: Wed, 12 Apr 2023 09:30:09 +0000
Message-ID: <225811.c1504958656@nixpkgs.nixlore.dev>
In-Reply-To: <225811@nixpkgs.nixlore.dev>
References: <225811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225811#issuecomment-1504958656
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The first commit reduce number of error so it can help another user to fix this package
> 
> We don't have iup packaged in nixpkgs, anyway... Maybe the easiest way is to autoPatchElf on binaries in https://aur.archlinux.org/packages/iup-bin?

Source code is here https://www.tecgraf.puc-rio.br/iup/

> Can we rebase this on https://github.com/NixOS/nixpkgs/pull/225775 once that is merged because there are a lot of darwin mark-as-broken in there.

Maybe remove allegro as broken in this other PR so we can merge without order.
