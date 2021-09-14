From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim 0.5.0 fails to build
Date: Tue, 14 Sep 2021 14:42:12 +0000
Message-ID: <137829.c919218558@nixpkgs.nixlore.dev>
In-Reply-To: <137829@nixpkgs.nixlore.dev>
References: <137829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137829#issuecomment-919218558
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would start with trying `nix run nixpkgs.neovim -c nvim -u NONE -c :checkhealth` (assuming you are on "legacy" `nix`)

If it works - then the culprit is `home-manager` indeed, if it does not - then likely something is wrong in your environment
