From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: add overwriteWebroot option
Date: Tue, 10 May 2022 14:58:25 +0000
Message-ID: <140898.r967938683@nixpkgs.nixlore.dev>
In-Reply-To: <140898@nixpkgs.nixlore.dev>
References: <140898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140898#pullrequestreview-967938683
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I also just realized that going back from the `/nextcloud` webroot, I had to tinker around with the dynamic configuration file `/var/lib/nextcloud/config/config.php`. Shouldn't the configuration from NixOS/Nixpkgs go into `/var/lib/nextcloud/config/override.config.php`, so that we avoid this? Or is this not possible?
