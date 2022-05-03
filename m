From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calamares Installer: include config in package
Date: Tue, 03 May 2022 19:45:51 +0000
Message-ID: <171422.c1116496262@nixpkgs.nixlore.dev>
In-Reply-To: <171422@nixpkgs.nixlore.dev>
References: <171422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171422#issuecomment-1116496262
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, calamares doesn't include any `settings.conf` file as that is meant for distros to do themselves. It is possible to add one by creating yet another patch, but even so, if we wanted NixOS branding and module, you still need the extensions to be installed. So I'm not sure what would be suitable to put in such a default config. Although one thing that I do plan on fixing is that right now even with `calamares-nixos`, it won't detect all the correct paths unless installed as a system package. I could probably use the `NIX_PROFILES` env var to correctly search more paths
