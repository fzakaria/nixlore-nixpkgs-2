From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakounePlugins.quickscope-kak: init at 1.0.0
Date: Tue, 12 Jan 2021 21:14:14 +0000
Message-ID: <106548.c759003377@nixpkgs.nixlore.dev>
In-Reply-To: <106548@nixpkgs.nixlore.dev>
References: <106548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106548#issuecomment-759003377
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres I'm not sure how `nixpkgs-review` works, but maybe it's not catching this because it needs to be configured as a Kakoune plugin.  I'm using my fork of nixpkgs with this in my config: https://github.com/eraserhd/dotfiles/blob/develop/kakoune/default.nix#L21

I know I can't build from master without commenting out quicksope-kak, and I'm definitely using it regularly...

`nix-build . -A kakounePlugins.quickscope-kak` also works for me.

```
jfelice@C02CW0J5ML87 nixpkgs (dogfood)
$ nix-build . -A kakounePlugins.quickscope-kak
/nix/store/d220k3fnbf0iwwdawc55980mkdy2zs81-quickscope-kak-1.0.0

jfelice@C02CW0J5ML87 nixpkgs (dogfood)
$ find -L result
result
result/share
result/share/kak
result/share/kak/autoload
result/share/kak/autoload/plugins
result/share/kak/autoload/plugins/quickscope.lua
result/share/kak/autoload/plugins/quickscope.kak
result/share/kak/autoload/plugins/quickscope.asciidoc

```
