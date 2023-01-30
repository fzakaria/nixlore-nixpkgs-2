From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cgit: init
Date: Mon, 30 Jan 2023 19:29:49 +0000
Message-ID: <167319.rc1091056105@nixpkgs.nixlore.dev>
In-Reply-To: <167319.patch.45f06d9712bd@nixpkgs.nixlore.dev>
References: <167319@nixpkgs.nixlore.dev> <167319.patch.45f06d9712bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167319#discussion_r1091056105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cgit.nix b/nixos/modules/services/networking/cgit.nix
> @@ -0,0 +1,204 @@
> [...]
> +            description = mdDoc "cgit repository settings, see cgitrc(5)";
> +            type = with types; attrsOf (attrsOf settingType);
> +            default = {};
> +            example = {
> +              blah = {
> +                path = "/srv/git/blah";
> +                desc = "some repo";
> +              };

```suggestion
              example = {
                path = "/var/lib/git/example";
                desc = "An example repository";
              };
```
