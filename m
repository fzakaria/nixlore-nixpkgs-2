From: "ljubitje" <ljubitje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassxc: Auto-Type feature not available
Date: Mon, 11 Nov 2024 11:49:10 +0000
Message-ID: <94715.c2467984701@nixpkgs.nixlore.dev>
In-Reply-To: <94715@nixpkgs.nixlore.dev>
References: <94715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94715#issuecomment-2467984701
X-GitHub-Login: ljubitje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No matter which workaround the user picks, it does not make a reproducible system because it requires manual intervention after installation.
Furthermore, this is another app where I ended up using the Flatpak version instead of the native nixpkgs because of a broken feature and more integrated workaround.

Can you please attempt to enable auto-type feature by setting cmake build flag `-DWITH_XC_AUTOTYPE=ON` as @mythsunwind suggested, if that is still a valid flag of course?
Or consider finding a solution with `QT_QPA_PLATFORM=xcb` or `platform -xcb`.

I am also interested in any other easily-reproducible solutions!

I hope I was of help and a fix will be implemented.
Thanks and all best, Klemen
