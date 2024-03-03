From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ride: init at 4.5.4097
Date: Sun, 03 Mar 2024 13:47:45 +0000
Message-ID: <250627.c1975170234@nixpkgs.nixlore.dev>
In-Reply-To: <250627@nixpkgs.nixlore.dev>
References: <250627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250627#issuecomment-1975170234
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These helper scripts are inside the upstream repo
https://github.com/Dyalog/ride/tree/master/CI/packagescripts/osx
Unfortunately I don't really have any experience with signing apps (probably needs some secrets) and neither do I really want to spend more time on fixing this, so I might just need to mark this as broken for darwin. Thanks for the help @eliandoran 

I'll make some final attempts based on
https://github.com/NixOS/nixpkgs/blob/9887be970bdd3f33439c646f4edbc8e34e09813f/pkgs/applications/graphics/drawio/default.nix#L59-L61

Which seems to disable code signing. (This is from one of the few source-built darwin-supported electron apps inside nixpkgs)
