From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yubioath-desktop 5.0.4: error finding yubikey
Date: Thu, 26 Nov 2020 07:28:41 +0000
Message-ID: <104940.c734125603@nixpkgs.nixlore.dev>
In-Reply-To: <104940@nixpkgs.nixlore.dev>
References: <104940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104940#issuecomment-734125603
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you give us the full store path of your executable i.e.:

```console
$ which yubioath-desktop
/nix/store/1qd8rh2pln0kq0v7c64rs3zxk2x63naq-yubioath-desktop-5.0.4/bin/yubioath-desktop
```

Does the error happen in a pure nix-shell:

```console
$ nix-shell --pure -p yubioath-desktop
[nix-shell:~/git/nixpkgs-review]$ yubioath-desktop
```
