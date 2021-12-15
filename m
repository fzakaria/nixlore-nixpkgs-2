From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: 7.3.2 -> 8.0.6
Date: Wed, 15 Dec 2021 18:54:22 +0000
Message-ID: <149085.rc769917376@nixpkgs.nixlore.dev>
In-Reply-To: <149085.patch.688b025cae85@nixpkgs.nixlore.dev>
References: <149085@nixpkgs.nixlore.dev> <149085.patch.688b025cae85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149085#discussion_r769917376
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
> @@ -63,7 +94,7 @@ buildGoModule rec {
>    '';
>  
>    meta = with lib; {
> -    description = "A SSH CA management suite";
> +    description = "Certificate authority and access plane for SSH, Kubernetes, web applications, and databases";

Teleport now does much more than just manage SSH certificates. Took this description straight from the GitHub repo, hopefully it's not too marketing-y.
