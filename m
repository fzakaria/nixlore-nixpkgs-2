From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: can't download luaunbound archive
Date: Tue, 23 Aug 2022 21:00:47 +0000
Message-ID: <188090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188090
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

I am trying to update the lua package set but luaunbound is blocking the update: 
error: unable to download 'https://code.zash.se/dl/luaunbound/luaunbound-1.0.0.tar.gz': Timeout was reached (28);
Seems like the website hosting the archive is down
https://luarocks.org/modules/zash/luaunbound
https://github.com/Zash/lua-unbound

Not sure what to do here, I could probably add some code to the updater to that it considers this derivation as broken ?
Otherwise contact their maintainer ? luaunbound seems only used by prosody: @globin what do you think ? could you contact the maintainer so that he fixes his hosting ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188090
