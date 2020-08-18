From: "wjjunyor-zz" <wjjunyor-zz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma broke after recent updates on unstable channel
Date: Tue, 18 Aug 2020 04:09:04 +0000
Message-ID: <95636.c675237388@nixpkgs.nixlore.dev>
In-Reply-To: <95636@nixpkgs.nixlore.dev>
References: <95636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95636#issuecomment-675237388
X-GitHub-Login: wjjunyor-zz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was just me asking if it was broken.
> This issue has been mentioned on **NixOS Discourse**. There might be relevant details there:
> 
> https://discourse.nixos.org/t/is-plasma-broken/8621/2

In my case, The activities and taskbar went down. I am also having the black screen as background.

The errors messages I've noticed are: 
> Ocorreu um erro ao carregar o arquivo QML: file:///nix/store/aril5n1mllyyfdgjp23va4wh8d8mbl13-plasma-desktop-5.17.5/share/plasma/plasmoids/org.kde.plasma.taskmanager/contents/ui/main.qml:27:1: module "org.kde.plasma.private.taskmanager" is not installed

>Ocorreu um erro ao carregar o arquivo QML: file:///nix/store/aril5n1mllyyfdgjp23va4wh8d8mbl13-plasma-desktop-5.17.5/share/plasma/plasmoids/org.kde.plasma.pager/contents/ui/main.qml:27:1: module "org.kde.plasma.private.pager" is not installed

 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.15, NixOS, 20.09pre238896.16fc531784a (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(wjjunyor): `"nixos-unstable-20.09pre228622.029a5de0839, nixpkgs-unstable-20.09pre228453.dcb64ea42e6"`
 - channels(root): `"nixos-20.09pre238896.16fc531784a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
