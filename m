From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-offline: 1.8.4 -> 1.8.5
Date: Sat, 13 Aug 2022 03:56:35 +0000
Message-ID: <186375.c1213646649@nixpkgs.nixlore.dev>
In-Reply-To: <186375@nixpkgs.nixlore.dev>
References: <186375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186375#issuecomment-1213646649
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should use nix-update-script if upstream is making tags in random order.
https://user-images.githubusercontent.com/20080233/184467575-88dbf511-c32b-46e2-9a06-d50a1b7f3217.png

gitUpdater will probably be a better choice for this case.
