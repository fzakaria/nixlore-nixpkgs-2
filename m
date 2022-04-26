From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Tue, 26 Apr 2022 22:07:42 +0000
Message-ID: <161788.c1110297863@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1110297863
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed those two issues in https://github.com/NixOS/calamares-nixos-extensions/commit/5720da37de485350e45de4e2f7dfad1f8ea555ad (and https://github.com/NixOS/calamares-nixos-extensions/commit/f8e559e02d41c06999f6ebf4ba0307e1d1c69909).

> should we really install vim, wget and firefox by default? in the default config it's commented out

Maybe not vim and wget, but I think having a browser installed by default would be useful to most users. So maybe just change so firefox is installed if the user selects a desktop environment?
