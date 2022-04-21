From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.night-theme-switcher: remove manual packaging
Date: Thu, 21 Apr 2022 12:59:29 +0000
Message-ID: <169578.c1105176328@nixpkgs.nixlore.dev>
In-Reply-To: <169578@nixpkgs.nixlore.dev>
References: <169578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169578#issuecomment-1105176328
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build successful in my system, `shell-version 42` and night-theme-switcher `version 63`.

Could you use this commit as your package source `nix.nixPath` just to be sure it actually still works. Since this might break the extension.
