From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chataigne: init at 1.8.0
Date: Sun, 01 Aug 2021 23:52:44 +0000
Message-ID: <131872.rc680585242@nixpkgs.nixlore.dev>
In-Reply-To: <131872.patch.7769d6e517b1@nixpkgs.nixlore.dev>
References: <131872@nixpkgs.nixlore.dev> <131872.patch.7769d6e517b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131872#discussion_r680585242
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/chataigne/default.nix b/pkgs/applications/misc/chataigne/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  extraInstallCommands = ''
> +    mv $out/bin/{${name},${pname}}
> +  '';
> +
> +  meta = with lib; {
> +    description = "Artist-friendly Modular Machine for Art and Technology";
> +    homepage = "https://benjamin.kuperberg.fr/chataigne";
> +    license = licenses.gpl2;

```suggestion
    license = licenses.gpl3Only;
```
See https://github.com/benkuper/Chataigne/blob/master/LICENSE
