From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: make autostart entry start client from path
Date: Wed, 27 Oct 2021 21:25:22 +0000
Message-ID: <143215.c953323943@nixpkgs.nixlore.dev>
In-Reply-To: <143215@nixpkgs.nixlore.dev>
References: <143215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143215#issuecomment-953323943
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to think if there are any downsides to this patch, I mean it wont matter much to me personally since I autostart nextcloud using the home-manager which uses pkgs.nextcloud, so the systemd service ends up with a /nix/store path.
