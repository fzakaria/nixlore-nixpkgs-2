From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vital: init at 1.5.5
Date: Mon, 10 Jul 2023 09:31:34 +0000
Message-ID: <242616.rc1257982638@nixpkgs.nixlore.dev>
In-Reply-To: <242616.rc1257961473@nixpkgs.nixlore.dev>
References: <242616@nixpkgs.nixlore.dev> <242616.rc1257961473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242616#discussion_r1257982638
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vital/default.nix b/pkgs/applications/audio/vital/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +, libGL
> +, freetype
> +}:
> +
> +let
> +  pkg_url = version: "https://builds.vital.audio/VitalAudio/vital/${builtins.replaceStrings ["."] ["_"] version}/VitalInstaller.zip";
> +in
> +stdenv.mkDerivation rec {

Interesting! I hadn't heard of this one yet, I like it!
