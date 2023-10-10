From: "Endle" <Endle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qt6.qtwebengine (darwin)
Date: Tue, 10 Oct 2023 13:55:18 +0000
Message-ID: <244151.c1755479403@nixpkgs.nixlore.dev>
In-Reply-To: <244151@nixpkgs.nixlore.dev>
References: <244151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244151#issuecomment-1755479403
X-GitHub-Login: Endle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to install qt5 `NIXPKGS_ALLOW_INSECURE=1 nix-shell -p qt5Full` on mac, I hit such issue

```
       error: Package ‘qtwebengine-5.15.14’ in /nix/store/nnmkxf1vk9280k0jkxhgzysi0lxzxnhl-source/pkgs/development/libraries/qt-5/modules/qtwebengine.nix:236 is marked as broken, refusing to evaluate.
```

```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/nnmkxf1vk9280k0jkxhgzysi0lxzxnhl-source`
```
Is this the same issue or a separate one?
