From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: "infinite recursion encountered" if config.checkMetaRecursively
Date: Thu, 29 Sep 2022 13:58:17 +0000
Message-ID: <193296.c1262325784@nixpkgs.nixlore.dev>
In-Reply-To: <193296@nixpkgs.nixlore.dev>
References: <193296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193296#issuecomment-1262325784
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this with at least the following packages: chromium, adwaita-icon-theme, gtk3, tracker, libsoup, sysprof.

I'm not sure what to make out of this. I don't really understand the `checkMetaRecursively` option and how it works. Initially my assumption was that this is a failure that should be reproducible even if `checkMetaRecursively = false;` if you just find the right package, but that might not be the case.

CC @oxij @vcunat
