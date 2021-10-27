From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client "Launch on System Startup" links by using a absolute path to the nextcloud-client executable
Date: Wed, 27 Oct 2021 20:52:32 +0000
Message-ID: <141816.c953301823@nixpkgs.nixlore.dev>
In-Reply-To: <141816@nixpkgs.nixlore.dev>
References: <141816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141816#issuecomment-953301823
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really have much to say about the PR's changes though, there are already a fair amount of packages that in their xdg autostart .desktop file have a /nix/store/ path, for example:
`org.fcitx.Fcitx5.desktop` and `org.gnome.SettingsDaemon.DiskUtilityNotify.desktop`.
