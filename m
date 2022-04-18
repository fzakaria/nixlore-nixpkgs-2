From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wp4nix: init at 1.0.0
Date: Mon, 18 Apr 2022 23:44:48 +0000
Message-ID: <169183.rc852487414@nixpkgs.nixlore.dev>
In-Reply-To: <169183.patch.3c0367bcc2e5@nixpkgs.nixlore.dev>
References: <169183@nixpkgs.nixlore.dev> <169183.patch.3c0367bcc2e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169183#discussion_r852487414
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wp4nix/default.nix b/pkgs/development/tools/wp4nix/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  prePatch = ''
> +    substituteInPlace main.go --replace nix-hash ${nix}/bin/nix-hash
> +    substituteInPlace svn.go --replace '"svn"' '"${subversion}/bin/svn"'
> +  '';
> +
> +  meta = with lib; {
> +    description = "like wp2nix, but in go and using svn";

```suggestion
    description = "Like wp2nix, but in go and using svn";
```
