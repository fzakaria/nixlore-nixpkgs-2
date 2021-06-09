From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] php.extensions: Updates to multiple extensions
Date: Wed, 09 Jun 2021 13:07:37 +0000
Message-ID: <126351.rc648283232@nixpkgs.nixlore.dev>
In-Reply-To: <126351.patch.c79d977ca150@nixpkgs.nixlore.dev>
References: <126351@nixpkgs.nixlore.dev> <126351.patch.c79d977ca150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126351#discussion_r648283232
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/protobuf/default.nix b/pkgs/development/php-packages/protobuf/default.nix
> @@ -3,28 +3,11 @@
> [...]
> +  version = "3.17.2";
> +  sha256 = "0i4npj4sl8ihkzxc6m3vv3nlqk952z9bfwnrk90a9yakw5gfhlz5";
>  
>    buildInputs = [ pcre2 ];
>  
> -  patches = [
> -    # TODO: remove with next update
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
