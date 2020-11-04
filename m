From: "plfaucher" <plfaucher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: undocumented: Mailspring requires `gnome-keyring.enable = true;`
Date: Wed, 04 Nov 2020 16:02:31 +0000
Message-ID: <102637.c721819538@nixpkgs.nixlore.dev>
In-Reply-To: <102637@nixpkgs.nixlore.dev>
References: <102637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102637#issuecomment-721819538
X-GitHub-Login: plfaucher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using XFCE+i3 as my setup, thus I don't have gnome-keyring. I do expect the package to work without it since the [Mailspring support FAQ](https://foundry376.zendesk.com/hc/en-us/articles/115001875571--I-m-getting-a-Password-Management-Error) states that both gnome-keyring or libsecret should resolve errors, and the [mailspring package bundles libsecret](https://github.com/NixOS/nixpkgs/blob/nixos-20.09/pkgs/applications/networking/mailreaders/mailspring/default.nix#L39).
