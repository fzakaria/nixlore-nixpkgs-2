From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhhyou.lv2: init at unstable-2020-07-31
Date: Mon, 01 Jun 2020 20:50:54 +0000
Message-ID: <89171.rc433482396@nixpkgs.nixlore.dev>
In-Reply-To: <89171.patch.f0e9e1b3a2cb@nixpkgs.nixlore.dev>
References: <89171@nixpkgs.nixlore.dev> <89171.patch.f0e9e1b3a2cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89171#discussion_r433482396
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/uhhyou.lv2/default.nix b/pkgs/applications/audio/uhhyou.lv2/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  version = "unstable-2020-05-27";
> +
> +  src = fetchgit {
> +    url = "https://github.com/ryukau/LV2Plugins";
> +    rev = "f20d1c8a624d3a757f820b5c41c70f6f9bb6dc22";
> +    deepClone = true;
> +    sha256 = "12g9j4rrhkw91sbnqi8xg8wkl5j34m0l7fdwhqa2ny526n52lq7k";
> +  };

Oh, silly me I didn't notice that before - Use `fetchFromGitHub`.
