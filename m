From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swagger-codegen3: init at 3.0.25
Date: Fri, 16 Apr 2021 17:12:23 +0000
Message-ID: <111930.rc615004370@nixpkgs.nixlore.dev>
In-Reply-To: <111930.patch.d7fda9f65c9c@nixpkgs.nixlore.dev>
References: <111930@nixpkgs.nixlore.dev> <111930.patch.d7fda9f65c9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111930#discussion_r615004370
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/swagger-codegen3/default.nix b/pkgs/tools/networking/swagger-codegen3/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    url = "https://repo1.maven.org/maven2/io/swagger/codegen/v3/${pname}-cli/${version}/${jarfilename}";
> +    sha256 = "1rdz45kmmg60fs7ddnla1xq30nah6s6rd18fqbjbjxng8r92brnd";
> +  };
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    install -D "$src" "$out/share/java/${jarfilename}"

```suggestion
    install -D $src $out/share/java/${jarfilename}
```
