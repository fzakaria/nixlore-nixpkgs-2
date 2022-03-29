From: "rbreslow" <rbreslow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcm2niix: add support for configuring optional compile-time modules
Date: Tue, 29 Mar 2022 17:03:08 +0000
Message-ID: <165477.rc837708619@nixpkgs.nixlore.dev>
In-Reply-To: <165477.rc835884552@nixpkgs.nixlore.dev>
References: <165477@nixpkgs.nixlore.dev> <165477.rc835884552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165477#discussion_r837708619
X-GitHub-Login: rbreslow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/dcm2niix/default.nix b/pkgs/applications/science/biology/dcm2niix/default.nix
> @@ -1,8 +1,15 @@
> [...]
>  , git
> +, openjpeg
> +, libyamlcpp
> +, zlib
> +, batchVersion ? false
> +, withJpegLs ? true
> +, withOpenJpeg ? true
> +, withSystemZlib ? true

See my comment here: https://github.com/NixOS/nixpkgs/pull/165477#discussion_r836826802.
