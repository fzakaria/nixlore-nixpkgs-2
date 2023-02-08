From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/imaginary: init
Date: Wed, 08 Feb 2023 01:34:05 +0000
Message-ID: <215222.rc1099531351@nixpkgs.nixlore.dev>
In-Reply-To: <215222.patch.78b83f65876f@nixpkgs.nixlore.dev>
References: <215222@nixpkgs.nixlore.dev> <215222.patch.78b83f65876f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215222#discussion_r1099531351
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/imaginary/default.nix b/pkgs/servers/imaginary/default.nix
> @@ -11,6 +17,14 @@ buildGoModule rec {
>      hash = "sha256-oEkFoZMaNNJPMisqpIneeLK/sA23gaTWJ4nqtDHkrwA=";
>    };
>  
> +  patches = [

can we document what this patch does, why we are including it, and when we can remove it?
