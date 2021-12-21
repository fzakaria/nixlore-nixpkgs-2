From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Calamares installer
Date: Tue, 21 Dec 2021 16:47:21 +0000
Message-ID: <100475.c998934644@nixpkgs.nixlore.dev>
In-Reply-To: <100475@nixpkgs.nixlore.dev>
References: <100475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100475#issuecomment-998934644
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used @adriaandegroot module as a base for a pair of modules I made in https://github.com/vlinkz/calamares-nixos-extensions. The first module [nixos-generate-config](https://github.com/vlinkz/calamares-nixos-extensions/tree/calamares/modules/nixos-generate-config) creates an initial filesystem and the second [nixos-customize-config](https://github.com/vlinkz/calamares-nixos-extensions/tree/calamares/modules/nixos-customize-config) adds options from the locale, keyboard, and users modules. Also to fix some broken modules I opened [#151508](https://github.com/NixOS/nixpkgs/pull/151508) Still haven't worked on branding at all, but tested a few basic installs with the modules and they seemed to work perfectly as expected. Haven't looked into adding new package options, but I think it shouldn't be too difficult given calamares' packaging module. Any thoughts on my implementation?
