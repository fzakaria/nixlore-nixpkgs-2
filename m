From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zinc: init at 0.2.8
Date: Tue, 16 Aug 2022 07:57:35 +0000
Message-ID: <186909.rc946452580@nixpkgs.nixlore.dev>
In-Reply-To: <186909.patch.0679aec84581@nixpkgs.nixlore.dev>
References: <186909@nixpkgs.nixlore.dev> <186909.patch.0679aec84581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186909#discussion_r946452580
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/zinc/default.nix b/pkgs/servers/search/zinc/default.nix
> @@ -0,0 +1,57 @@
> +{ lib
> +, buildGo117Module

Please don't add new packages that depend on 1.17, it is EOL and will be removed as soon as is practical.
