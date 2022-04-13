From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki-bin: 2.1.49 -> 2.1.51
Date: Wed, 13 Apr 2022 10:06:44 +0000
Message-ID: <168300.rc849311511@nixpkgs.nixlore.dev>
In-Reply-To: <168300.rc849289110@nixpkgs.nixlore.dev>
References: <168300@nixpkgs.nixlore.dev> <168300.rc849289110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168300#discussion_r849311511
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/bin.nix b/pkgs/games/anki/bin.nix
> @@ -46,9 +47,10 @@ in
>  
>  if stdenv.isLinux then buildFHSUserEnv (appimageTools.defaultFhsEnvArgs // {
>    name = "anki";
> +  targetPkgs = pkgs: (with pkgs; [ xorg.libxkbfile krb5 ]);

Great, just add those explanations to the code
