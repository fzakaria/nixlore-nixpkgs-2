From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: remove xdg-utils build dependency as it is wrapped later anyway
Date: Sat, 02 Mar 2024 17:17:04 +0000
Message-ID: <246038.c1974855965@nixpkgs.nixlore.dev>
In-Reply-To: <246038@nixpkgs.nixlore.dev>
References: <246038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246038#issuecomment-1974855965
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 246038` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- archivebox
- archivebox.dist

  1 package failed to build:

- redisinsight

  73 packages built:

- authy
- aws-azure-login
- bilibili
- bitwarden-desktop
- bitwarden-directory-connector
- bruno
- camunda-modeler
- chromium
- chromium.sandbox
- deltachat-desktop
- drawio
- drawio-headless
- electron (electron_28)
- electron_26
- electron_27
- element-desktop
- element-desktop-wayland
- fast-cli
- freetube
- headset
- heroic
- heroic-unwrapped
- itch
- jitsi-meet-electron
- logseq
- mattermost-desktop
- mermaid-cli
- mermaid-filter
- micropad
- morgen
- nix-tour
- obsidian
- open-stage-control
- pandoc-drawio-filter
- pandoc-drawio-filter.dist
- percollate
- playwright-test
- pocket-casts
- podman-desktop
- pritunl-client
- puppeteer-cli
- python311Packages.mkdocs-drawio-exporter
- python311Packages.mkdocs-drawio-exporter.dist
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- python312Packages.mkdocs-drawio-exporter
- python312Packages.mkdocs-drawio-exporter.dist
- python312Packages.pytest-playwright
- python312Packages.pytest-playwright.dist
- r2modman
- revolt-desktop
- sharedown
- sitespeed-io
- standardnotes
- stretchly
- super-productivity
- teams-for-linux
- terra-station
- thedesk
- threema-desktop
- uhk-agent
- uhk-udev-rules
- uivonim
- ungoogled-chromium
- ungoogled-chromium.sandbox
- vesktop
- vhs
- vieb
- wayback
- webcord
- webcord-vencord
- webtorrent_desktop
- youtube-music

---

~~~bash
# git describe --abbrev=40
24.05-pre-39203-g0267739e11e44bb791b747565758c6446b01eac7
# nix-build nixos/tests/chromium.nix -A stable -A ungoogled
/nix/store/6l1rl1mn51arb48zb1gd60hmzzi6bx4d-vm-test-run-chromium-stable
/nix/store/qmmr5vhg5v9vgwkxwlskjxpgc5hsq9y2-vm-test-run-chromium-ungoogled
~~~

I also manually tested `element-desktop` and `chromium` under wayland (sway).

LGTM
