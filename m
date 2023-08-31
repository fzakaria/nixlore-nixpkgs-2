From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: add licensing information for plugins
Date: Thu, 31 Aug 2023 18:59:43 +0000
Message-ID: <238407.c1701597340@nixpkgs.nixlore.dev>
In-Reply-To: <238407@nixpkgs.nixlore.dev>
References: <238407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238407#issuecomment-1701597340
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change breaks my configuration. 
As described in the [wiki](https://nixos.wiki/wiki/Nextcloud#Apps) I add apps to nextcloud, via extraApps:

eg.:
```
    extraApps = {
      spreed = pkgs.fetchNextcloudApp rec {
        url = "https://github.com/nextcloud-releases/spreed/releases/download/v17.0.2/spreed-v17.0.2.tar.gz";
        sha256 = "sha256-TJuQYQQGjXcf4YIsP0mIOlJA8DB8z698FfWU9Os2bh0=";
      };
```
Due to breaking changes, I now need to also provide `license` as an argument for `fetchNextcloudApp.
Shouldn't breaking changes be documented somewhere?
