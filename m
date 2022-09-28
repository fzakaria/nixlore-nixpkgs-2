From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refurb: init at 1.7.0
Date: Wed, 28 Sep 2022 22:19:40 +0000
Message-ID: <193309.rc982907093@nixpkgs.nixlore.dev>
In-Reply-To: <193309.patch.7dafcde4520b@nixpkgs.nixlore.dev>
References: <193309@nixpkgs.nixlore.dev> <193309.patch.7dafcde4520b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193309#discussion_r982907093
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/refurb/default.nix b/pkgs/development/tools/refurb/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  pythonImportsCheck = [
> +    "refurb"
> +  ];
> +
> +  meta = with lib; {
> +    description = "A tool for refurbishing and modernizing Python codebases";
> +    homepage = "https://github.com/dosisod/refurb";
> +    license = with licenses; [ gpl3 ];

https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206
