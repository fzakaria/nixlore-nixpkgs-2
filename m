From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Tue, 27 Dec 2022 21:30:11 +0000
Message-ID: <197613.rc1057923742@nixpkgs.nixlore.dev>
In-Reply-To: <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.patch.56ecab709a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1057923742
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/coder.nix b/nixos/modules/services/web-apps/coder.nix
> @@ -0,0 +1,172 @@
> [...]
> +        default = "coder";
> +        description = lib.mdDoc ''
> +          Group under which the coder service runs.
> +
> +          ::: {.note}
> +          If left as the default value this group will automatically be created
> +          on system activation, otherwise the sysadmin is responsible for
> +          ensuring the group exists before the maddy service starts.

```suggestion
          on system activation, otherwise it needs to be configured manually.
```
