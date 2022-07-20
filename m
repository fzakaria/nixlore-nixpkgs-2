From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] midi-trigger: init at 0.0.4
Date: Wed, 20 Jul 2022 20:47:53 +0000
Message-ID: <182015.rc926041209@nixpkgs.nixlore.dev>
In-Reply-To: <182015.rc925997957@nixpkgs.nixlore.dev>
References: <182015@nixpkgs.nixlore.dev> <182015.rc925997957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182015#discussion_r926041209
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/midi-trigger/default.nix b/pkgs/applications/audio/midi-trigger/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  buildPhase = ''
> +    make BUILD_DIR=.
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p -- "$out/lib/lv2"
> +    mv -- "$pname".lv2 "$out/lib/lv2"

@K900 do you mean no change requested in this case? So I can resolve the thread?
