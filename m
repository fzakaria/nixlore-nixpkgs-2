From: "berberman" <berberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fcitx5-mozc: init at 2.26.4220.102
Date: Thu, 21 Jan 2021 06:41:56 +0000
Message-ID: <109735.rc561635100@nixpkgs.nixlore.dev>
In-Reply-To: <109735.rc559504928@nixpkgs.nixlore.dev>
References: <109735@nixpkgs.nixlore.dev> <109735.rc559504928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109735#discussion_r561635100
X-GitHub-Login: berberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-mozc.nix
> @@ -0,0 +1,119 @@
> [...]
> +  inherit (python3Packages) python gyp six;
> +  japanese_usage_dictionary = fetchFromGitHub {
> +    owner = "hiroyuki-komatsu";
> +    repo = "japanese-usage-dictionary";
> +    rev = "e5b3425575734c323e1d947009dd74709437b684";
> +    sha256 = "0pyrpz9c8nxccwpgyr36w314mi8h132cis8ijvlqmmhqxwsi30hm";
> +  };
> +  # abseil-cpp in nixpkgs is too old

How can I do that? Could you please give some instructions?
