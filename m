From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Add optional libdbusmenu-glib support
Date: Sun, 23 Aug 2020 11:25:16 +0000
Message-ID: <96078.r472999880@nixpkgs.nixlore.dev>
In-Reply-To: <96078@nixpkgs.nixlore.dev>
References: <96078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96078#pullrequestreview-472999880
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Are you using this on Ubuntu? From Electron's source-code comments this should only be required for Unity, but if it affects other environments as well we could enable it by default.

**Edit:**
> libdbusmenu support is needed in some cases - eg. when using appmenu on Plasma/Xfce/Cinnamon or Budgie.

Nvm, feel free to enable this by default (i.e. without `enableLibdbusmenuSupport`) if it also helps/works on "Plasma/Xfce/Cinnamon or Budgie".
