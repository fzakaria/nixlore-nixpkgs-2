From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ns-usbloader: init at 7.0
Date: Fri, 28 Jul 2023 22:26:59 +0000
Message-ID: <245931.c1656398728@nixpkgs.nixlore.dev>
In-Reply-To: <245931@nixpkgs.nixlore.dev>
References: <245931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245931#issuecomment-1656398728
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing ` nix-build /nix/store/jx6920dp838289g67bwqd5vkwcxf9bf2-ns-usbloader-7.0-maven-deps.drv --check --keep-failed` locally gives back the exact same every time. Leading me to believe that architecture, maven/java versions, or similar changes in input may be at play.
