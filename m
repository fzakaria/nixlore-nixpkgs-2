From: "snicket2100" <snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmbusmeters: init at 1.12.0
Date: Thu, 06 Apr 2023 19:07:05 +0000
Message-ID: <225032.c1499498281@nixpkgs.nixlore.dev>
In-Reply-To: <225032@nixpkgs.nixlore.dev>
References: <225032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225032#issuecomment-1499498281
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was doing my best, but I still haven't contibuted to that many packages so I may still not know many best practices.

The installation script provided with the package does plenty of stuff we don't need (https://github.com/wmbusmeters/wmbusmeters/blob/master/install.sh), like installing default configuration files, creating users, logrotate rules, creating a systemd service. So instead of neutering it I chose to build my own `installPhase` from scratch. Not sure this is the best idea though :/

Are there any resources covering code guidelines? I found https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md and https://nixos.org/manual/nixpkgs/stable/#chap-reviewing-contributions but I feel like these two don't really cover everything...
