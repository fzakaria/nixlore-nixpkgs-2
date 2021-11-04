From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-cpp: 0.14.0 -> 1.32.1
Date: Thu, 04 Nov 2021 15:06:06 +0000
Message-ID: <143693.rc742928599@nixpkgs.nixlore.dev>
In-Reply-To: <143693.patch.33c991cf656b@nixpkgs.nixlore.dev>
References: <143693@nixpkgs.nixlore.dev> <143693.patch.33c991cf656b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143693#discussion_r742928599
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/google-cloud-cpp/default.nix b/pkgs/development/libraries/google-cloud-cpp/default.nix
> @@ -1,76 +1,76 @@
> [...]
> -      -i CMakeLists.txt
> -    '';
> -  };
> -  _nlohmann_json = fetchurl {
> -    url = "https://github.com/nlohmann/json/releases/download/v3.4.0/json.hpp";
> -    sha256 = "0pw3jpi572irbp2dqclmyhgic6k9rxav5mpp9ygbp9xj48gnvnk3";
> +    rev = googleapisRev;
> +    hash = "sha256:1xrnh77vb8hxmf1ywqsifzd39kylhbdyah0b0b9bm7nw0mnahssl";

Nit: This should use sha256 or an Sri hash, not a mixture of both.
