From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fairfax-hd: init at unstable-2022-09-04
Date: Wed, 21 Sep 2022 17:08:17 +0000
Message-ID: <192231.rc976790384@nixpkgs.nixlore.dev>
In-Reply-To: <192231.patch.eb4ddea628dd@nixpkgs.nixlore.dev>
References: <192231@nixpkgs.nixlore.dev> <192231.patch.eb4ddea628dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192231#discussion_r976790384
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/fairfax-hd/default.nix b/pkgs/data/fonts/fairfax-hd/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  hash = "sha256-JpmVFW2tGF34ZpvJlS1txVhuych+THKEsvl25l9k4CQ=";
> +
> +  meta = {
> +    homepage = "https://www.kreativekorp.com/software/fonts/fairfaxhd/";
> +    description = "Fairfax HD fonts";
> +    license = lib.licenses.ofl;
> +    maintainers = [ lib.maintainers.anselmschueler ];
> +  };

```suggestion
  meta = with lib; {
    homepage = "https://www.kreativekorp.com/software/fonts/fairfaxhd/";
    description = "Fairfax HD fonts";
    license = licenses.ofl;
    maintainers = with maintainers; [ anselmschueler ];
  };
```
