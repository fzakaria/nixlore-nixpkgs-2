From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password-gui: Patch op-ssh-sign to work
Date: Tue, 04 Oct 2022 12:47:05 +0000
Message-ID: <193454.c1266942055@nixpkgs.nixlore.dev>
In-Reply-To: <193454@nixpkgs.nixlore.dev>
References: <193454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193454#issuecomment-1266942055
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> deduping

I think we could do something like https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/atom/default.nix here

> adding the shared electron arguments

Can you give me an example? 

> wrapping the other helper that's distributed with it

Why should we wrap the helper (especially 1Password-BrowserSupport,1Password-KeyringHelper) as they are properly working? (or did I get something wrong?)
