From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password-gui: Patch op-ssh-sign to work
Date: Tue, 04 Oct 2022 13:17:43 +0000
Message-ID: <193454.c1266983147@nixpkgs.nixlore.dev>
In-Reply-To: <193454@nixpkgs.nixlore.dev>
References: <193454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193454#issuecomment-1266983147
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you give me an example?

I'm talking about `NIXOS_OZONE_WL`, which is helpful if you're running 1p on Wayland and have fractional scaling. I've been relying on it for a while.

> Why should we wrap the helper (especially 1Password-BrowserSupport,1Password-KeyringHelper) as they are properly working? (or did I get something wrong?)

There's also `1Password-HIDHelper`, I'm unclear on its purpose or functionality. We do not currently wrap it.
