From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino: use buildFHSUserEnv to support compilation of boards
Date: Tue, 09 Nov 2021 19:37:04 +0000
Message-ID: <144772.rc745951630@nixpkgs.nixlore.dev>
In-Reply-To: <144772.patch.5e4c4fe76ed6@nixpkgs.nixlore.dev>
References: <144772@nixpkgs.nixlore.dev> <144772.patch.5e4c4fe76ed6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144772#discussion_r745951630
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/arduino/arduino-core/chrootenv.nix b/pkgs/development/embedded/arduino/arduino-core/chrootenv.nix
> @@ -0,0 +1,46 @@
> [...]
> +in
> +buildFHSUserEnv {
> +  name = "${pname}-${version}";
> +
> +  targetPkgs = arduino-pkgs;
> +  multiPkgs = null;
> +
> +  meta = with lib; {

meta should be last.
