From: "b-m-f" <b-m-f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails due to wg-quick
Date: Mon, 04 Dec 2023 19:41:57 +0000
Message-ID: <228055.c1839354564@nixpkgs.nixlore.dev>
In-Reply-To: <228055@nixpkgs.nixlore.dev>
References: <228055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228055#issuecomment-1839354564
X-GitHub-Login: b-m-f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I am experiencing this as well. It happens on every single machine set up with `wg-quick` and deployed with `deploy-rs`.
> > This seems to happen every time I update my flakes before deploying.
> 
> Do you have NM enabled?
```
# systemctl status NetworkManager
Unit NetworkManager.service could not be found.
```

These are all headless servers without NetworkManager.
