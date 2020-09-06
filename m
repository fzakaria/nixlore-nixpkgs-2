From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plujain-ramp: init at v1.1.3
Date: Sun, 06 Sep 2020 16:50:16 +0000
Message-ID: <97140.rc484091345@nixpkgs.nixlore.dev>
In-Reply-To: <97140.patch.0e5bad71c805@nixpkgs.nixlore.dev>
References: <97140@nixpkgs.nixlore.dev> <97140.patch.0e5bad71c805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97140#discussion_r484091345
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/plujain-ramp/default.nix b/pkgs/applications/audio/plujain-ramp/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "1bc1fed211e140c7330d6035122234afe78e5257";
> +    sha256 = "1k7qpr8c15d623c4zqxwdklp98amildh03cqsnqq5ia9ba8z3016";
> +  };
> +
> +  installFlags = [ "INSTALL_PATH=$(out)/lib/lv2" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Plujain-Ramp is a mono rhythmic tremolo LV2 Audio Plugin.";


The description shouldn't start with the name.
