From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/podman: sort files into directories
Date: Thu, 09 Dec 2021 10:59:29 +0000
Message-ID: <149769.rc765678893@nixpkgs.nixlore.dev>
In-Reply-To: <149769.rc765639072@nixpkgs.nixlore.dev>
References: <149769@nixpkgs.nixlore.dev> <149769.rc765639072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149769#discussion_r765678893
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman/network-socket.nix b/nixos/modules/virtualisation/podman/network-socket.nix
> @@ -9,6 +9,10 @@ let
>  
>  in
>  {
> +  imports = [
> +    ./network-socket-ghostunnel.nix
> +  ];

Not sure I understand if you're suggesting a change or not?

Do you want it moved here with the other imports?

https://github.com/NixOS/nixpkgs/blob/96d1f311fdfad3bd7d79f4a1eb9569865d8ded17/nixos/modules/virtualisation/podman/default.nix#L41-L45
