From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers: install sessionData.desktops
Date: Fri, 09 Oct 2020 23:03:29 +0000
Message-ID: <100112.c706436996@nixpkgs.nixlore.dev>
In-Reply-To: <100112@nixpkgs.nixlore.dev>
References: <100112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100112#issuecomment-706436996
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I tried dropping setting `XDG_DATA_DIRS` in the `gdm.nix`, but it doesn't find any sessions. I'm not sure why that is, though. Maybe it's because it's a system service so it has the very minimal environment?
