From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 0.16.0 -> 0.18.4
Date: Mon, 27 Feb 2023 23:31:40 +0000
Message-ID: <214799.rc1119421802@nixpkgs.nixlore.dev>
In-Reply-To: <214799.patch.34b27d45c174@nixpkgs.nixlore.dev>
References: <214799@nixpkgs.nixlore.dev> <214799.patch.34b27d45c174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214799#discussion_r1119421802
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sunshine/default.nix b/pkgs/servers/sunshine/default.nix
> @@ -23,31 +25,33 @@
> [...]
> -    sha256 = "sha256-o489IPza1iLoe74Onn2grP5oeNy0ZYdrvBoMEWlbwCE=";
> +    sha256 = "sha256-nPUWBka/fl1oTB0vTv6qyL7EHh7ptFnxwfV/jYtloTc=";
>      fetchSubmodules = true;
>    };
>  
> -  # remove pre-built ffmpeg; use ffmpeg from nixpkgs
> +  # remove pre-built ffmpeg; restore ability to find and use external ffmpeg
>    patches = [ ./ffmpeg.diff ];

Where is the patch from? How do we update or rebase it?
