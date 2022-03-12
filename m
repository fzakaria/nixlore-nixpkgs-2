From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Sat, 12 Mar 2022 22:52:53 +0000
Message-ID: <162063.rc825360882@nixpkgs.nixlore.dev>
In-Reply-To: <162063.rc825307744@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev> <162063.rc825307744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#discussion_r825360882
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/lxd-image-server.nix b/nixos/modules/services/networking/lxd-image-server.nix
> @@ -56,11 +56,9 @@ in
>          frequency = "daily";
>          rotate = 21;
>          create = "755 lxd-image-server ${cfg.group}";
> -        missingok = true;

nevermind, i was thinking about some other PR while looking at the files
