From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminfo: add enableAllTerminfo option
Date: Tue, 12 Oct 2021 19:11:40 +0000
Message-ID: <140607.rc727418929@nixpkgs.nixlore.dev>
In-Reply-To: <140607.patch.a03b332b81d8@nixpkgs.nixlore.dev>
References: <140607@nixpkgs.nixlore.dev> <140607.patch.a03b332b81d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140607#discussion_r727418929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/terminfo.nix b/nixos/modules/config/terminfo.nix
> @@ -1,9 +1,32 @@
> [...]
>  {
> +
> +  options.environment.enableAllTerminfo = with lib; mkOption {
> +    default = false;
> +    type = types.bool;
> +    description = ''
> +      Turn on this option, if you want to install all separately packaged terminfo
> +      packages.

```suggestion
      Whether to install all terminfo outputs
```
