From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfwbar: init at 1.0_beta11
Date: Tue, 16 May 2023 00:30:38 +0000
Message-ID: <232069.rc1194478777@nixpkgs.nixlore.dev>
In-Reply-To: <232069.patch.763dbd1d4676@nixpkgs.nixlore.dev>
References: <232069@nixpkgs.nixlore.dev> <232069.patch.763dbd1d4676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232069#discussion_r1194478777
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sfwbar/default.nix b/pkgs/applications/misc/sfwbar/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, libpulseaudio
> +, libmpdclient
> +, libxkbcommon
> +,
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "sfwbar";
> +  version = "1.0_beta11";

Is there any particular reason for using this beta release?
