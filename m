From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starspace: init at 8aee0a950aa607c023e5c91cff518bec335b5df5
Date: Sun, 17 Jan 2021 17:55:06 +0000
Message-ID: <109651.rc559215581@nixpkgs.nixlore.dev>
In-Reply-To: <109651.patch.f8b69fa6d2fc@nixpkgs.nixlore.dev>
References: <109651@nixpkgs.nixlore.dev> <109651.patch.f8b69fa6d2fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109651#discussion_r559215581
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/starspace/default.nix b/pkgs/applications/science/machine-learning/starspace/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "facebookresearch";
> +    repo = "starspace";
> +    inherit rev;
> +    sha256 = "0sc7a37z1skb9377a1qs8ggwrkz0nmpybx7sms38xj05b702kbvj";
> +  };
> +
> +  nativeBuildInputs = [ boost165 ];

This seems like to belong rather to `buildInputs`.

Also are you use newer boost cannot be used? If yes, please provide a comment describing the issue when building with newer boost (i.e. `boost` package).
