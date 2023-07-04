From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wooting: update udev rules
Date: Tue, 04 Jul 2023 19:29:02 +0000
Message-ID: <225055.rc1252304664@nixpkgs.nixlore.dev>
In-Reply-To: <225055.rc1249565936@nixpkgs.nixlore.dev>
References: <225055@nixpkgs.nixlore.dev> <225055.rc1249565936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225055#discussion_r1252304664
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wooting-udev-rules/default.nix b/pkgs/os-specific/linux/wooting-udev-rules/default.nix
> @@ -2,9 +2,9 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "wooting-udev-rules";
> -  version = "20210525";
> +  version = "20230331";

Putting "unstable" in there kinda implies there is a stable version, no?

But it's fine. I changed it.
