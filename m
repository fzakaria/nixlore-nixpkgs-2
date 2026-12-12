From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.oxygen-icons: Including package causes `gtk-update-icon-cache: The generated cache was invalid.` error
Date: Sat, 12 Dec 2026 21:21:40 +0000
Message-ID: <594966.c7660163230@nixpkgs.nixlore.dev>
In-Reply-To: <594966@nixpkgs.nixlore.dev>
References: <594966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594966#issuecomment-7660163230
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`boot.kernelModules = ["ntsync"];` should work just fine. The timespan is probably in the next 12-24 hours.
