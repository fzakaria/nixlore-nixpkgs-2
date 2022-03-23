From: "nyakase" <nyakase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] saladbind: init at 1.7.4
Date: Wed, 23 Mar 2022 14:51:16 +0000
Message-ID: <165359.rc833362241@nixpkgs.nixlore.dev>
In-Reply-To: <165359.patch.ea11c137dbad@nixpkgs.nixlore.dev>
References: <165359@nixpkgs.nixlore.dev> <165359.patch.ea11c137dbad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165359#discussion_r833362241
X-GitHub-Login: nyakase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/saladbind/default.nix b/pkgs/applications/misc/saladbind/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  srcAndDependencies = nodePackages.package.override rec {
> +    inherit src;
> +  };
> +
> +  meta = with lib; {
> +    name = pname;
> +    version = version;
> +    description = "SaladBind is third party integration for Salad";

Just your friendly co-creator of the software joining in...
```suggestion
    description = "SaladBind is a third party integration for Salad";
```
