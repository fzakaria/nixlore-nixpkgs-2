From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhandy: 1.0.3 -> 1.1.90
Date: Sun, 21 Feb 2021 22:16:13 +0000
Message-ID: <113946.c782937353@nixpkgs.nixlore.dev>
In-Reply-To: <113946@nixpkgs.nixlore.dev>
References: <113946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113946#issuecomment-782937353
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113946` at b4c0f579 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  32 packages built:

- adapta-gtk-theme <https://gist.github.com/c5e237ec3e48779ec8518f4cb98da179>
- calls <https://gist.github.com/042f1eaf8ca62d101049953a922936fd>
- chrome-gnome-shell <https://gist.github.com/fc6aa1230fb7f0019563222422044654>
- epiphany <https://gist.github.com/ccc39e5dba14f3f99a5ee349729d360a> (gnome3.epiphany)
- feeds <https://gist.github.com/c0d66b17d55e4945b98c8e0f6f68bbca>
- gnome-tour <https://gist.github.com/6337c759ca79ea5a2f32576269ac6a8a>
- gnome-usage <https://gist.github.com/4e53f4989219be7a0a84fa0f648fa11e> (gnome3.gnome-usage)
- gnome3.geary <https://gist.github.com/909b607be565af75b0ddb123dab0c819>
- gnome3.gnome-calendar <https://gist.github.com/adad489743f9d2429a9ddb1cff6d25b7>
- gnome3.gnome-clocks <https://gist.github.com/d610e9bc40b7878fc97c10e346a70819>
- gnome3.gnome-contacts <https://gist.github.com/038dd41891cc614b12811dc4d74957c3>
- gnome3.gnome-control-center <https://gist.github.com/e4b547a9a13c363ebc9c8801837c1e04> (gnome3.gnome_control_center)
- gnome3.gnome-initial-setup <https://gist.github.com/75eac62f610b642d1b67057511a2aa5d>
- gnome3.gnome-maps <https://gist.github.com/7a52c007f743cf8e3c1a50bc6ea62499>
- gnome3.gnome-screenshot <https://gist.github.com/bf40eccf0ee79291ba13622b99f673e1>
- gnome3.gnome-session <https://gist.github.com/d9e4acb856fbd75626763fe408112cd8> (gnome3.gnome_session)
- gnome3.gnome-shell <https://gist.github.com/ffddaa40a534d08e6a134684538c9553> (gnome3.gnome_shell)
- gnome3.gnome-sound-recorder <https://gist.github.com/b5d9efba82d39a6c64297c1bac595aa0>
- gnome3.gnome-terminal <https://gist.github.com/ea5f9bb91061892e60b895401efa42b6> (gnome3.gnome_terminal)
- gnome3.gnome-tweaks <https://gist.github.com/cb2b8de7993f0315573b731512245bcf> (gnome3.gnome-tweak-tool)
- gnome3.pomodoro <https://gist.github.com/c48085345c328be269a385a09210dca5>
- gnome3.seahorse <https://gist.github.com/d316f84df6389c17e7bff23a7d49cb2f>
- gnomeExtensions.easyScreenCast <https://gist.github.com/57216673d59a7a4fe471c1c2f318c9ba>
- gnomeExtensions.gsconnect <https://gist.github.com/c1cc1b95f8da6e606675b68b972a010c>
- libhandy <https://gist.github.com/8a5545a22d48087311b0cf7376a3f504>
- lollypop <https://gist.github.com/c160b38b9c054351b0b58424c6cc350f>
- newsflash <https://gist.github.com/28c760cec3671d9ffdf49d40cbcbf66f>
- pantheon.elementary-greeter <https://gist.github.com/dbe520d75c25f27312d9a85eba95fec7>
- pantheon.elementary-onboarding <https://gist.github.com/d44a84adb4d4a25b04cb31cb91f66d70>
- pantheon.elementary-session-settings <https://gist.github.com/ff9fe6d63974cbbe8fc8f048e2f01942>
- pantheon.wingpanel-applications-menu <https://gist.github.com/27f578de15b72a3750aa962370f04732>
- pantheon.wingpanel-with-indicators <https://gist.github.com/8f8665b55aa80bba60716c7a5b077cfd>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/libraries/libhandy/default.nix:74:3:
```
   |
74 |   checkPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `gnome3`.
Near pkgs/development/libraries/libhandy/default.nix:12:3:
```
   |
12 | , gnome3
   |   ^
```
