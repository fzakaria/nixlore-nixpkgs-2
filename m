From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-music-kontrollers: init
Date: Wed, 09 Mar 2022 14:47:35 +0000
Message-ID: <106822.rc822726899@nixpkgs.nixlore.dev>
In-Reply-To: <106822.patch.3de1c0516f8b@nixpkgs.nixlore.dev>
References: <106822@nixpkgs.nixlore.dev> <106822.patch.3de1c0516f8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106822#discussion_r822726899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -851,6 +852,7 @@ mapAliases ({
>    parity = openethereum; # Added 2020-08-01
>    parity-ui = throw "parity-ui was removed because it was broken and unmaintained by upstream"; # Added 2022-01-10
>    parquet-cpp = throw "'parquet-cpp' has been renamed to/replaced by 'arrow-cpp'"; # Converted to throw 2022-02-22
> +  patchmatrix = throw "'patchmatrix has been renamed to/replaced by 'open-music-kontrollers.patchmatrix'"; # Added 2022-03-09

```suggestion
  patchmatrix = throw "'patchmatrix' has been renamed to/replaced by 'open-music-kontrollers.patchmatrix'"; # Added 2022-03-09
```
