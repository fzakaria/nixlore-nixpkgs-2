From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] circumflex: init at 2.6
Date: Mon, 17 Oct 2022 09:41:31 +0000
Message-ID: <196149.rc996842696@nixpkgs.nixlore.dev>
In-Reply-To: <196149.rc996831393@nixpkgs.nixlore.dev>
References: <196149@nixpkgs.nixlore.dev> <196149.rc996831393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196149#discussion_r996842696
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/circumflex/default.nix b/pkgs/applications/networking/circumflex/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +buildGoModule rec {
> +  pname = "circumflex";
> +  version = "2.6";
> +
> +  src = fetchFromGitHub {
> +    repo = "circumflex";
> +    owner = "bensadeh";
> +    rev = "2.6";

I mean using `rev = version;`, so you get the `version` value from the outer attrset.
