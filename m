From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Thu, 13 May 2021 20:17:23 +0000
Message-ID: <120479.rc632078232@nixpkgs.nixlore.dev>
In-Reply-To: <120479.r659267483@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.r659267483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r632078232
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/manim-community/default.nix b/pkgs/applications/video/manim-community/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +      3Blue1Brown on YouTube. This is the community maintained version of
> +      manim.
> +    '';
> +    homepage = "https://github.com/ManimCommunity/manim";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ friedelino ];
> +  };
> +}

```suggestion
  meta = with lib; {
    ...
    license = licenses.mit;
    maintainers = with maintainers; [ friedelino ];
  };
}
```
