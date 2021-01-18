From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] 1password: add shell completion
Date: Mon, 18 Jan 2021 18:37:23 +0000
Message-ID: <102268.rc559743178@nixpkgs.nixlore.dev>
In-Reply-To: <102268.patch.63b5f821d1c5@nixpkgs.nixlore.dev>
References: <102268@nixpkgs.nixlore.dev> <102268.patch.63b5f821d1c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102268#discussion_r559743178
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password/default.nix b/pkgs/applications/misc/1password/default.nix
> @@ -21,6 +21,8 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = stdenv.lib.optionals stdenv.isDarwin [ xar cpio ];
>  
> +  postPhases = [ "postInstall" ];
> +

Is this required?
