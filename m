From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.gi-adwaita build stuck
Date: Wed, 25 Dec 2024 19:10:06 +0000
Message-ID: <164686.c2561979521@nixpkgs.nixlore.dev>
In-Reply-To: <164686@nixpkgs.nixlore.dev>
References: <164686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164686#issuecomment-2561979521
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gi-adwaita does take the `gi-g{t,d}k_4` versions as an input, so in theory it should work. Does this issue still occur, has someone retried the build?

```
  gi-adwaita = super.gi-adwaita.override {
    gi-gdk = self.gi-gdk_4;
    gi-gtk = self.gi-gtk_4;
  };
```
