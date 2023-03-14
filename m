From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/regreet: init
Date: Tue, 14 Mar 2023 12:31:48 +0000
Message-ID: <221075.rc1135470298@nixpkgs.nixlore.dev>
In-Reply-To: <221075.rc1134715086@nixpkgs.nixlore.dev>
References: <221075@nixpkgs.nixlore.dev> <221075.rc1134715086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221075#discussion_r1135470298
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
> @@ -0,0 +1,67 @@
> [...]
> +}:
> +let
> +  cfg = config.programs.regreet;
> +  settingsFormat = pkgs.formats.toml { };
> +in
> +{
> +  options.programs.regreet = {
> +    enable = lib.mkEnableOption (lib.mdDoc "") // {

I clearly needed sleep. I forgot to add `lib.mdDoc` before `''`. Couldn't figure out what was wrong. Thanks.
