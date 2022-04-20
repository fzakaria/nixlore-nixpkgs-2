From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: 4.3.0 -> 4.3.1
Date: Wed, 20 Apr 2022 17:41:07 +0000
Message-ID: <168304.rc854395772@nixpkgs.nixlore.dev>
In-Reply-To: <168304.patch.da80a59e8f64@nixpkgs.nixlore.dev>
References: <168304@nixpkgs.nixlore.dev> <168304.patch.da80a59e8f64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168304#discussion_r854395772
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libwebsockets/default.nix b/pkgs/development/libraries/libwebsockets/default.nix
> @@ -76,7 +79,13 @@ in {
> [...]
>  
>    libwebsockets_4_3 = generic {
> -    version = "4.3.0";
> -    sha256 = "13lxb487mqlzbsbv6fbj50r1717mfwdy87ps592lgfy3307yqpr4";
> +    version = "4.3.1";
> +    sha256 = "sha256-lB3JHh058cQc5rycLnHk3JAOgtku0nRCixN5U6lPKq8=";
> +    patches = [
> +      (fetchpatch {

A comment wouldn't hurt why we want this. otherwise LGTM
