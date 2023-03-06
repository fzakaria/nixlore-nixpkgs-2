From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ydotool: module init
Date: Mon, 06 Mar 2023 07:31:31 +0000
Message-ID: <191911.rc1126032076@nixpkgs.nixlore.dev>
In-Reply-To: <191911.patch.a6a168353549@nixpkgs.nixlore.dev>
References: <191911@nixpkgs.nixlore.dev> <191911.patch.a6a168353549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191911#discussion_r1126032076
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ydotool.nix b/nixos/modules/programs/ydotool.nix
> @@ -0,0 +1,32 @@
> [...]
> +let
> +  cfg = config.programs.ydotool;
> +in
> +
> +{
> +
> +  options = {
> +    programs.ydotool = {

```suggestion
    services.ydotool = {
```
