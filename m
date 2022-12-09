From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swaylock not getting through pam check, when installed through home-manager
Date: Fri, 09 Dec 2022 16:38:01 +0000
Message-ID: <158025.c1344519567@nixpkgs.nixlore.dev>
In-Reply-To: <158025@nixpkgs.nixlore.dev>
References: <158025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158025#issuecomment-1344519567
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into this as well ( https://github.com/coreyoconnor/sway-gnome )

@colemickens should `systemctl --user import-evnrionment` or `dbus-update-activation-environment` be used? Or are both needed for specific imports? I'm entirely ignorant of both. `sway-gnome` uses both (copy-pasted without much thought) throughout.
