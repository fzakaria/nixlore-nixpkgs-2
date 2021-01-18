From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poica: init at 0.2.0
Date: Mon, 18 Jan 2021 00:34:53 +0000
Message-ID: <91211.rc559264576@nixpkgs.nixlore.dev>
In-Reply-To: <91211.patch.9e609056031c@nixpkgs.nixlore.dev>
References: <91211@nixpkgs.nixlore.dev> <91211.patch.9e609056031c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91211#discussion_r559264576
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/poica/default.nix b/pkgs/development/libraries/poica/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    cp -r include/ $out
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
