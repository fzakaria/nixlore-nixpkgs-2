From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Stash-bin: Init at 0.18.0
Date: Fri, 13 Jan 2023 11:50:37 +0000
Message-ID: <210307.rc1069319061@nixpkgs.nixlore.dev>
In-Reply-To: <210307@nixpkgs.nixlore.dev>
References: <210307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210307#discussion_r1069319061
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/stash.nix b/nixos/modules/services/misc/stash.nix
> @@ -0,0 +1,133 @@
> [...]
> +
> +  options.services.stash = {
> +    enable = mkEnableOption "Stash";
> +
> +    user = mkOption {
> +      type = types.str;
> +      default = "stash";
> +      description = "User account under which Stash runs.";

```suggestion
      description = mdDoc "User account under which Stash runs.";
```
same for all other descriptions.
