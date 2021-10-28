From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonobuoy: 0.53.2 -> 0.54.0
Date: Thu, 28 Oct 2021 21:28:38 +0000
Message-ID: <143417.rc738788069@nixpkgs.nixlore.dev>
In-Reply-To: <143417.patch.e997e62b0039@nixpkgs.nixlore.dev>
References: <143417@nixpkgs.nixlore.dev> <143417.patch.e997e62b0039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143417#discussion_r738788069
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/sonobuoy/default.nix b/pkgs/applications/networking/cluster/sonobuoy/default.nix
> @@ -5,7 +5,7 @@ let rev = "981a3ffd4368600eb1a5bca3f12a251e80895d37";
>  in
>  buildGoModule rec {
>    pname = "sonobuoy";
> -  version = "0.53.2"; # Do not forget to update `rev` above
> +  version = "0.54.0"; # Do not forget to update `rev` above

Shouldn't the rev above be updated?
