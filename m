From: "7FM" <7FM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: x2goclient segfaults when trying to connect
Date: Mon, 07 Mar 2022 14:45:54 +0000
Message-ID: <163122.c1060765164@nixpkgs.nixlore.dev>
In-Reply-To: <163122@nixpkgs.nixlore.dev>
References: <163122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163122#issuecomment-1060765164
X-GitHub-Login: 7FM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having the same issue while using sway. Here is my current workaround: `QT_QPA_PLATFORM=xcb x2goclient` (see my [wrapper](https://github.com/7FM/nixos-dotfiles/blob/15801df90bf48153977b296e05529ac01e7cc6ce/home-manager/modules/submodule/x2go-wayland-wrapper.nix#L5)).
