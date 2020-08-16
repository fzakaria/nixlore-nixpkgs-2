From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bschaffl: init at 0.3
Date: Sun, 16 Aug 2020 18:54:03 +0000
Message-ID: <91341.rc471145933@nixpkgs.nixlore.dev>
In-Reply-To: <91341.patch.d1ac4a71f8a6@nixpkgs.nixlore.dev>
References: <91341@nixpkgs.nixlore.dev> <91341.patch.d1ac4a71f8a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91341#discussion_r471145933
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bschaffl/default.nix b/pkgs/applications/audio/bschaffl/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/sjaehn/BSchaffl";
> +    description = "Pattern-controlled MIDI amp & time stretch LV2 plugin";

It is no longer said to be experimental in the readme.
