From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dawPlugins: init
Date: Sat, 18 Jul 2020 13:57:15 +0000
Message-ID: <89547.rc456792589@nixpkgs.nixlore.dev>
In-Reply-To: <89547.rc436194684@nixpkgs.nixlore.dev>
References: <89547@nixpkgs.nixlore.dev> <89547.rc436194684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89547#discussion_r456792589
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/daw-plugins.nix b/pkgs/top-level/daw-plugins.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ConstantDetuneChorus  = callPackage ../applications/audio/magnetophonDSP/ConstantDetuneChorus { };
> +  faustCompressors =  callPackage ../applications/audio/magnetophonDSP/faustCompressors { };
> +  LazyLimiter = callPackage ../applications/audio/magnetophonDSP/LazyLimiter { };
> +  MBdistortion = callPackage ../applications/audio/magnetophonDSP/MBdistortion { };
> +  pluginUtils = callPackage ../applications/audio/magnetophonDSP/pluginUtils  { };
> +  RhythmDelay = callPackage ../applications/audio/magnetophonDSP/RhythmDelay { };
> +  VoiceOfFaust = callPackage ../applications/audio/magnetophonDSP/VoiceOfFaust { };
> +  shelfMultiBand = callPackage ../applications/audio/magnetophonDSP/shelfMultiBand  { };

OK.
