From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6ct and qt6Packages.qtstyleplugins-kvantum are not working together
Date: Tue, 17 Oct 2023 13:05:29 +0000
Message-ID: <239909.c1766380538@nixpkgs.nixlore.dev>
In-Reply-To: <239909@nixpkgs.nixlore.dev>
References: <239909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239909#issuecomment-1766380538
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe this?
> 
> https://github.com/NixOS/nixpkgs/blob/094681cd1e14261333f503bcbfacbb62362b686a/nixos/modules/config/qt.nix#L111-L116
> 
> It's very important that both Qt 5 and Qt 6 plugin paths are linked

Interesting that the Qt modules in Home-Manager does neither of them, and `qt5ct` still works.

But I will try this later.
