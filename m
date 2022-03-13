From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimpPlugins.bimp: init at 2.6
Date: Sun, 13 Mar 2022 07:44:11 +0000
Message-ID: <163031.rc825406647@nixpkgs.nixlore.dev>
In-Reply-To: <163031.rc824262337@nixpkgs.nixlore.dev>
References: <163031@nixpkgs.nixlore.dev> <163031.rc824262337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163031#discussion_r825406647
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/plugins/default.nix b/pkgs/applications/graphics/gimp/plugins/default.nix
> @@ -66,6 +66,36 @@ in
> [...]
> +      hash = "sha256-IJ3+/9UwxJTRo0hUdzlOndOHwso1wGv7Q4UuhbsFkco=";
> +    };
> +
> +    nativeBuildInputs = with pkgs; [ which ];
> +
> +    installPhase = ''
> +      runHook preInstall
> +      installPlugin bin/bimp

@jtojnar Good catch, thanks for the patch!
