From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmopolitan: init at 0.3
Date: Sun, 28 Feb 2021 09:45:33 +0000
Message-ID: <114628.rc584268249@nixpkgs.nixlore.dev>
In-Reply-To: <114628.patch.5203f119314b@nixpkgs.nixlore.dev>
References: <114628@nixpkgs.nixlore.dev> <114628.patch.5203f119314b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114628#discussion_r584268249
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cosmopolitan/default.nix b/pkgs/development/libraries/cosmopolitan/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +      ./hello.com
> +      printf "test successful" > $out
> +    '';
> +  };
> +  meta = with lib; {
> +    homepage = "https://justine.lol/cosmopolitan/";
> +    description = "your build-once run-anywhere c library";
> +    platforms = platforms.all;

```suggestion
    platforms = platforms.x86_64;
```
checked on my RPi4, cosmopolitan currently only supports intel64. Maybe in future revisions idk.
