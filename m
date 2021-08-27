From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.33 -> 0.3.34
Date: Fri, 27 Aug 2021 04:55:11 +0000
Message-ID: <135819.c906924566@nixpkgs.nixlore.dev>
In-Reply-To: <135819@nixpkgs.nixlore.dev>
References: <135819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135819#issuecomment-906924566
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135819` at 70de7b5b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- easyeffects
- obs-studio-plugins.obs-ndi

  26 packages failed to build:

- chrome-gnome-shell <https://gist.github.com/a3dc8651115a45413bad16e502f22f47>
- chromium <https://gist.github.com/6462cad859a3162a9f7ad39ea1b05061>
- gnome.cheese <https://gist.github.com/345206b20019fb9d97f2f69dea3c95fa>
- gnome.gnome-remote-desktop <https://gist.github.com/02cffbc8653b7da1e0eeea0e02e1a92c>
- gnome.gnome-session <https://gist.github.com/6b7716b4193faf9132a56f70a663c178> (gnome.gnome_session)
- gnome.gnome-shell <https://gist.github.com/b99a0d1e35cb517bdc477f47f14296fa> (gnome.gnome_shell)
- gnome.mutter <https://gist.github.com/83a353cd807b135f3ea70944b818838b>
- gnomeExtensions.easyScreenCast <https://gist.github.com/a78890e7efa02dcdb61405b880ab2aae>
- gnomeExtensions.gsconnect <https://gist.github.com/f6121c004d20d90f1d2990e42d899837>
- helvum <https://gist.github.com/71f0a96e844b65a0477fa44817de0da3>
- libsForQt5.kde-cli-tools <https://gist.github.com/7504e5b7d37181d525306b57b34e6844> (libsForQt515.kde-cli-tools ,plasma5Packages.kde-cli-tools)
- libsForQt5.krohnkite <https://gist.github.com/37c58ea83936c6d122bf6333a6fe3e1f> (libsForQt515.krohnkite ,plasma5Packages.krohnkite)
- libsForQt5.kwin <https://gist.github.com/4ddaaae5aa144a8ec7058afcd6a73da6> (libsForQt515.kwin ,plasma5Packages.kwin)
- libsForQt5.kwin-dynamic-workspaces <https://gist.github.com/6b3d09424157c188b6251e805af37b83> (libsForQt515.kwin-dynamic-workspaces ,plasma5Packages.kwin-dynamic-workspaces)
- libsForQt5.kwin-tiling <https://gist.github.com/da0068be55d1314f12084eeea4b9928d> (libsForQt515.kwin-tiling ,plasma5Packages.kwin-tiling)
- libsForQt5.parachute <https://gist.github.com/87611bede85c50482497f26f41c8f99b> (libsForQt515.parachute ,plasma5Packages.parachute)
- libsForQt5.plasma-workspace <https://gist.github.com/ffb9e963a570b9994d8ee44adad33556> (libsForQt515.plasma-workspace ,plasma5Packages.plasma-workspace)
- libsForQt5.systemsettings <https://gist.github.com/be7a35713b0e8035d4cdbda44b998a4f> (libsForQt515.systemsettings ,plasma5Packages.systemsettings)
- pantheon.elementary-session-settings <https://gist.github.com/5f23a9573bc98865bc1ad8fc45baae19>
- phoc <https://gist.github.com/aef5258e6d493cccc5fcf0f361526c8a>
- pipewire <https://gist.github.com/e0680193bc40dc48b8163c590448431c>
- puppeteer-cli <https://gist.github.com/a0a005124ff661f0002cd3d7c3942360>
- ungoogled-chromium <https://gist.github.com/74211184579b42aa0a2d628b699c9b29>
- vimix-gtk-themes <https://gist.github.com/d4ae18dc4f0a95f03d2c6dcda777b90a>
- whitesur-gtk-theme <https://gist.github.com/2a9891c3fc4c072c843ac97dd6aee058>
- xdg-desktop-portal-wlr <https://gist.github.com/69875a06c818ddb4301e091217624f6d>

  67 packages skipped due to time constraints:

- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- empathy (gnome.empathy)
- fast-cli
- firefox-esr-78-unwrapped (firefoxPackages.firefox-esr-78)
- firefox-esr-91-unwrapped (firefoxPackages.firefox-esr-91)
- xulrunner (firefox-unwrapped)
- gnome.gnome-contacts
- gnome.gnome-control-center (gnome.gnome_control_center)
- gnome.gnome-terminal (gnome.gnome_terminal)
- ...

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
