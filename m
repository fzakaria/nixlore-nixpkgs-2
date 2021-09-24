From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloak: init at 0.2.0
Date: Fri, 24 Sep 2021 09:16:18 +0000
Message-ID: <139296.rc715452458@nixpkgs.nixlore.dev>
In-Reply-To: <139296.rc715438077@nixpkgs.nixlore.dev>
References: <139296@nixpkgs.nixlore.dev> <139296.rc715438077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139296#discussion_r715452458
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cloak/default.nix b/pkgs/applications/misc/cloak/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "139z2ga0q7a0vwfnn5hpzsz5yrrrr7rgyd32yvfj5sxiywkmczs7";
> +  };
> +
> +  cargoSha256 = "0af38wgwmsamnx63dwfm2nrkd8wmky3ai7zwy0knmifgkn4b7yyj";
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/evansmurithi/${pname}";

Modified as suggested.
