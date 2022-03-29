From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcm2niix: add support for configuring optional compile-time modules
Date: Tue, 29 Mar 2022 09:54:32 +0000
Message-ID: <165477.rc837285593@nixpkgs.nixlore.dev>
In-Reply-To: <165477.patch.d1c3fea7ecbe@nixpkgs.nixlore.dev>
References: <165477@nixpkgs.nixlore.dev> <165477.patch.d1c3fea7ecbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165477#discussion_r837285593
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/dcm2niix/default.nix b/pkgs/applications/science/biology/dcm2niix/default.nix
> @@ -17,7 +24,22 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ cmake git ];
> -  buildInputs = [ libyamlcpp ];
> +  buildInputs = with lib;

I don't think we need with here. lib is so short and nice that we can just write it out.
