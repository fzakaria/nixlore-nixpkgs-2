From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devede: 4.8.8 -> 4.16.0, move to GitLab
Date: Tue, 24 Nov 2020 21:42:34 +0000
Message-ID: <104806.rc529896283@nixpkgs.nixlore.dev>
In-Reply-To: <104806.patch.edd823b713c6@nixpkgs.nixlore.dev>
References: <104806@nixpkgs.nixlore.dev> <104806.patch.edd823b713c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104806#discussion_r529896283
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/devede/default.nix b/pkgs/applications/video/devede/default.nix
> @@ -1,18 +1,18 @@
> [...]
> +  name = "devede-4.16.0";
>    namePrefix = "";
>  
> -  src = fetchFromGitHub {
> +  src = fetchFromGitLab {
>      owner = "rastersoft";
>      repo = "devedeng";
> -    rev = "c518683fbcd793aa92249e4fecafc3c3fea7da68";

Please use version here.
