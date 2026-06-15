From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: Nushell configuration
Date: Mon, 15 Jun 2026 16:26:36 +0000
Message-ID: <193880.c4710043823@nixpkgs.nixlore.dev>
In-Reply-To: <193880@nixpkgs.nixlore.dev>
References: <193880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193880#issuecomment-4710043823
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is tangential, but many programs are lacking a `enableNushellIntegration` because of this

Also and famously, `command-not-found` does not work with nushell (also see #532042)

However, [`installShellCompletion` does support nushell](https://github.com/NixOS/nixpkgs/blob/e711415100c53bb79af9decac2a8df18946f234d/pkgs/by-name/in/installShellFiles/setup-hook.sh#L106), weirdly enough
