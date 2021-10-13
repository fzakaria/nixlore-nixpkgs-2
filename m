From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alpnpass: init at 0.1
Date: Wed, 13 Oct 2021 08:43:57 +0000
Message-ID: <141468.rc727836519@nixpkgs.nixlore.dev>
In-Reply-To: <141468.patch.e0968c03d709@nixpkgs.nixlore.dev>
References: <141468@nixpkgs.nixlore.dev> <141468.patch.e0968c03d709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141468#discussion_r727836519
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/alpnpass/default.nix b/pkgs/applications/networking/alpnpass/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +      Unlike most SSL stripping solutions this tool will negotiate ALPN and
> +      preserve the negotiated protocol all the way to the target.
> +    '';
> +    homepage = "https://github.com/VerSprite/alpnpass";
> +    license = licenses.unlicense;
> +    maintainers = [ maintainers.raboof ];
> +
> +  };

```suggestion
    maintainers = [ maintainers.raboof ];
  };
```
