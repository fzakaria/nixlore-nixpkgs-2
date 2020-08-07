From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma5 + i3 ignore qt theme settings
Date: Fri, 07 Aug 2020 16:24:56 +0000
Message-ID: <94482.c670599294@nixpkgs.nixlore.dev>
In-Reply-To: <94482@nixpkgs.nixlore.dev>
References: <94482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94482#issuecomment-670599294
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nix creates `plasma5+i3` session, which is available in SDDM.

That's a mistake, NixOS should not be creating any sessions for Plasma, but using upstream's `plasma` session. This created configuration is not supported.
