From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmopolitan: init at 0.3
Date: Sun, 28 Feb 2021 10:16:13 +0000
Message-ID: <114628.rc584272127@nixpkgs.nixlore.dev>
In-Reply-To: <114628.patch.5203f119314b@nixpkgs.nixlore.dev>
References: <114628@nixpkgs.nixlore.dev> <114628.patch.5203f119314b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114628#discussion_r584272127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cosmopolitan/default.nix b/pkgs/development/libraries/cosmopolitan/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    '';
> +  };
> +  meta = with lib; {
> +    homepage = "https://justine.lol/cosmopolitan/";
> +    description = "your build-once run-anywhere c library";
> +    platforms = platforms.all;
> +    license = licenses.isc;
> +    maintainers = [ maintainers.lourkeur maintainers.tomberek ];

```suggestion
    maintainers = with maintainers; [ lourkeur tomberek ];
```
