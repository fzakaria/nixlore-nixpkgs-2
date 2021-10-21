From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedv: init at 1.6.1
Date: Thu, 21 Oct 2021 11:08:37 +0000
Message-ID: <142368.rc733567416@nixpkgs.nixlore.dev>
In-Reply-To: <142368.patch.32e10ca78a45@nixpkgs.nixlore.dev>
References: <142368@nixpkgs.nixlore.dev> <142368.patch.32e10ca78a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142368#discussion_r733567416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lpcnetfreedv/default.nix b/pkgs/development/libraries/lpcnetfreedv/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = "0dc5935bbf49ff3ba3c9654cc2f802838ebbaead";
> +    sha256 = "0r6488z40fkar11ync8achpg5l6qz7y7cbh7cs3b3w4fsxn58q9i";
> +  };
> +
> +  data = fetchurl {
> +    url = "http://rowetel.com/downloads/deep/lpcnet_${dataVersion}.tgz";
> +    sha256 = "1j1695hm2pg6ri611f9kr3spm4yxvpikws55z9zxizai8y94152h";
> +  };

...and this to a let in.
