From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Sun, 25 May 2025 08:39:52 +0000
Message-ID: <259641.c2907694614@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-2907694614
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You're supposed to run `xdg-open https://gitlab.com` and check if a new tab/window opens visiting GitLab. Mind you, if the browser is open, a new tab will likely open, not a window. So check the existing window(s), if any before concluding the behavior.

If I **don't have** in configuration.nix file
`      systemd.user.extraConfig = ''DefaultEnvironment="PATH=/run/wrappers/bin:/etc/profiles/per-user/%u/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin"'';`
Clicking on a link in other app such as Thunderbird, **doesn't open** it in my web browser.
However, launching `xdg-open https://gitlab.com` in terminal does open a tab in the web browser.


If I **do have** in configuration.nix file the line
`      systemd.user.extraConfig = ''DefaultEnvironment="PATH=/run/wrappers/bin:/etc/profiles/per-user/%u/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin"'';`
Clicking on a link in other app such as Thunderbird, **DO open** it in my web browser.
And of course, launching `xdg-open https://gitlab.com` in terminal does open a tab in the web browser too.
