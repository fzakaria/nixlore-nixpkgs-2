From: "Eliot00" <Eliot00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: vimPlugins.everforest
Date: Tue, 01 Mar 2022 06:01:29 +0000
Message-ID: <162053.c1055053087@nixpkgs.nixlore.dev>
In-Reply-To: <162053@nixpkgs.nixlore.dev>
References: <162053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162053#issuecomment-1055053087
X-GitHub-Login: Eliot00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I forgot back to `master` branch, but after `git checkout master`, a new error occured:

```console
❯ ./update.py --add "sainnhe/everforest" --proc=1
warning: error: unable to download 'https://cache.nixos.org/4kmhbmvq4jfxjakxi13zphyxdv0hh9jd.narinfo': Couldn't resolve host name (6); retrying in 349 ms
warning: error: unable to download 'https://cache.nixos.org/4kmhbmvq4jfxjakxi13zphyxdv0hh9jd.narinfo': Couldn't resolve host name (6); retrying in 690 ms
warning: error: unable to download 'https://cache.nixos.org/4kmhbmvq4jfxjakxi13zphyxdv0hh9jd.narinfo': Couldn't resolve host name (6); retrying in 1123 ms
warning: error: unable to download 'https://cache.nixos.org/4kmhbmvq4jfxjakxi13zphyxdv0hh9jd.narinfo': Couldn't resolve host name (6); retrying in 2778 ms
error: unable to download 'https://cache.nixos.org/4kmhbmvq4jfxjakxi13zphyxdv0hh9jd.narinfo': Couldn't resolve host name (6)
```

Manually requested: `curl https://cache.nixos.org/4kmhbmvq4jfxjakxi13zphyxdv0hh9jd.narinfo`, response was 404
