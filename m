From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noisetorch: init at 0.5.1-beta
Date: Tue, 21 Jul 2020 07:43:52 +0000
Message-ID: <93480.rc457900740@nixpkgs.nixlore.dev>
In-Reply-To: <93480.patch.6954abfa1267@nixpkgs.nixlore.dev>
References: <93480@nixpkgs.nixlore.dev> <93480.patch.6954abfa1267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93480#discussion_r457900740
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rnnoise-plugin/default.nix b/pkgs/development/libraries/rnnoise-plugin/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  buildInputs = [ cmake ];
> +
> + 
> +  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A real-time noise suppression plugin for voice based on Xiph's RNNoise.";

```suggestion
    description = "A real-time noise suppression plugin for voice based on Xiph's RNNoise";
```

Small nitpick: nixpkgs contribution guidelines require that there is no period at the end of the description
