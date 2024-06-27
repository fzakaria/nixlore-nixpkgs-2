From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl mask --runtime has no effect
Date: Thu, 27 Jun 2024 21:41:27 +0000
Message-ID: <252591.c2195707561@nixpkgs.nixlore.dev>
In-Reply-To: <252591@nixpkgs.nixlore.dev>
References: <252591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252591#issuecomment-2195707561
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a quirk of the fact that nixos puts its systemd configuration in `/etc` rather than `/usr/lib`, because systemd prioritizes `/etc` over `/run` over `/usr/lib`.
