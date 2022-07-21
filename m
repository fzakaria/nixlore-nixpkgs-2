From: "Gooberpatrol66" <Gooberpatrol66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package does not uninstall completely on gentoo
Date: Thu, 21 Jul 2022 22:33:38 +0000
Message-ID: <181415.c1191997304@nixpkgs.nixlore.dev>
In-Reply-To: <181415@nixpkgs.nixlore.dev>
References: <181415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181415#issuecomment-1191997304
X-GitHub-Login: Gooberpatrol66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out QT_PLUGIN_PATH is set when using nix's konsole. If konsole is installed from gentoo, the variable is unset and kdeconnect works.
