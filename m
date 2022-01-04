From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add systemWide option
Date: Tue, 04 Jan 2022 16:15:57 +0000
Message-ID: <153426.rc778208152@nixpkgs.nixlore.dev>
In-Reply-To: <153426.rc778205585@nixpkgs.nixlore.dev>
References: <153426@nixpkgs.nixlore.dev> <153426.rc778205585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153426#discussion_r778208152
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -352,6 +352,7 @@ in
>        moonraker = 320;
>        distcc = 321;
>        webdav = 322;
> +      pipewire = 323;

How to have dynamic IDs with socket units? I have tried it but couldn't get it to work. But totally open for suggestions!
