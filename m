From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/misc/wordlist: init
Date: Mon, 07 Feb 2022 19:07:38 +0000
Message-ID: <158034.rc800971965@nixpkgs.nixlore.dev>
In-Reply-To: <158034.rc800389107@nixpkgs.nixlore.dev>
References: <158034@nixpkgs.nixlore.dev> <158034.rc800389107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158034#discussion_r800971965
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/wordlist.nix b/nixos/modules/misc/wordlist.nix
> @@ -0,0 +1,116 @@
> [...]
> +in
> +{
> +  options = {
> +    environment.wordlist = {
> +      enable = mkEnableOption "wordlist environment variables.";
> +
> +      lists = mkOption {
> +        type = types.nonEmptyListOf ( specType );

I'm not quite sure I understand!  But I've made the requested change.
