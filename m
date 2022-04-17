From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] devilutionx: 1.3.0 -> 1.4.0
Date: Sun, 17 Apr 2022 04:06:18 +0000
Message-ID: <169005.rc851699573@nixpkgs.nixlore.dev>
In-Reply-To: <169005.patch.db4a2977daef@nixpkgs.nixlore.dev>
References: <169005@nixpkgs.nixlore.dev> <169005.patch.db4a2977daef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169005#discussion_r851699573
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/devilutionx/default.nix b/pkgs/games/devilutionx/default.nix
> @@ -16,57 +18,75 @@
>  
>  let
>    # TODO: submit a PR upstream to allow system copies of these libraries where possible
> -  asio = fetchurl {
> +
> +  # fork with patches, far behind upstream
> +  asio = fetchurl rec {

No need for `rec`.
