From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl_1_1 mark as insecure/remove before 23.05 branchoff
Date: Fri, 12 May 2023 17:58:41 +0000
Message-ID: <210452.c1546093947@nixpkgs.nixlore.dev>
In-Reply-To: <210452@nixpkgs.nixlore.dev>
References: <210452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210452#issuecomment-1546093947
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm reasonably sure that xivlauncher is only affected by this because steam-run depends on openssl_1_1. It would probably be possible to craft a stripped-down version of the steam-run environment specifically for xivlauncher, but if steam-run is going to be updated to remove the openssl_1_1 dependency then I won't bother trying, so: what's the plan for steam-run?
