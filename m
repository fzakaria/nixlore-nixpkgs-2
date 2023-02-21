From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: p7zip fails to cross-compile to mingw
Date: Tue, 21 Feb 2023 15:43:34 +0000
Message-ID: <195366.c1438700952@nixpkgs.nixlore.dev>
In-Reply-To: <195366@nixpkgs.nixlore.dev>
References: <195366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195366#issuecomment-1438700952
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
λ nix run nixpkgs#p7zip -- --help | grep sfx
  -sfx[{name}] : Create SFX archive
λ nix run nixpkgs#_7zz -- --help | grep sfx
  -sfx[{name}] : Create SFX archive
```

Looks like it

I will close this for now since again I think it requires some upstream changes and https://github.com/NixOS/nixpkgs/pull/217472 is merged now.
Once upstream p7zip supports mingw and someone wants `p7zip` instead of `_7zz` then I'm happy to revisit this

---

As a note the issue I linked in my comment above is now gone since the p7zip repo no longer has issues enabled
