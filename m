From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] viper4linux-gui: init at unstable-2022-04-23
Date: Wed, 02 Mar 2022 18:39:21 +0000
Message-ID: <156461.c1057258665@nixpkgs.nixlore.dev>
In-Reply-To: <156461@nixpkgs.nixlore.dev>
References: <156461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156461#issuecomment-1057258665
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do we configure it if the config path is in $out?

We don't need to modify $out, it's a default configuration.
Configuration can be overridden in `~/.config/viper4linux/`
