From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Wed, 13 Apr 2022 01:16:40 +0000
Message-ID: <161788.c1097451341@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1097451341
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Screen reader does not seem to work in the installer on GNOME ISO (Settings → Accessibility → Screen Reader).
We build Qt support for AT-SPI https://github.com/NixOS/nixpkgs/issues/39499, we [no longer run the installer as root](https://github.com/NixOS/nixpkgs/pull/66338), and it does not look like it is a Wayland issue since Qt-based Wireshark is visible to Orca just fine. Looks like it might be a long standing bug of not being usable https://github.com/calamares/calamares/issues/1294

I wanted to try to log in to X session to test if it works there but it does not look like that is possible on the ISO – GDM just logs me straight in after clicking the user so I am not able to access the session chooser.
