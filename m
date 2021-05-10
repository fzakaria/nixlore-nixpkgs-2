From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.rtoml: init at 0.6.1
Date: Mon, 10 May 2021 06:41:32 +0000
Message-ID: <122400.rc629083981@nixpkgs.nixlore.dev>
In-Reply-To: <122400.rc629082707@nixpkgs.nixlore.dev>
References: <122400@nixpkgs.nixlore.dev> <122400.rc629082707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122400#discussion_r629083981
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rtoml/default.nix b/pkgs/development/python-modules/rtoml/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  checkInputs = [ pytestCheckHook ];
> +  preCheck = ''
> +    cd tests
> +  '';
> +
> +  meta = with lib; {
> +    description = "A better TOML library for python implemented in rust";

this was copied directly from their github page, though i seem to recall capitalizing "Rust"
i agree with your editorial direction but would want to keep a mention of Rust, if for no other reason, that it explains the package name
