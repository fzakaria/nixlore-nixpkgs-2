From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] WIP: chatwoot
Date: Mon, 26 Apr 2021 09:22:37 +0000
Message-ID: <120566.rc620121712@nixpkgs.nixlore.dev>
In-Reply-To: <120566.patch.b614c3c3ab85@nixpkgs.nixlore.dev>
References: <120566@nixpkgs.nixlore.dev> <120566.patch.b614c3c3ab85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120566#discussion_r620121712
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/chatwoot/default.nix b/pkgs/servers/chatwoot/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +  installPhase = ''
> +    lnk() {
> +      LOCAL="$out/$1"
> +      TARGET="$2"
> +      if [ -z "$TARGET" ]; then
> +        TARGET="/run/chatwoot/$1"
> +      fi
> +      rm -rf "$LOCAL"

```suggestion
      rm -r "$LOCAL"
```
