From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opencascade-occt_7-4 init version freeze at 7.4.0p1
Date: Sun, 04 Sep 2022 22:11:06 +0000
Message-ID: <189762.rc962375798@nixpkgs.nixlore.dev>
In-Reply-To: <189762.patch.f35a110c4a96@nixpkgs.nixlore.dev>
References: <189762@nixpkgs.nixlore.dev> <189762.patch.f35a110c4a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189762#discussion_r962375798
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencascade-occt_7-4/default.nix b/pkgs/development/libraries/opencascade-occt_7-4/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    license = licenses.lgpl21;  # essentially...
> +    # The special exception defined in the file OCCT_LGPL_EXCEPTION.txt
> +    # are basically about making the license a little less share-alike.
> +    maintainers = with maintainers; [ cafkafk ];
> +    platforms = platforms.all;
> +  };
> +
> +}

```suggestion
  };
}
```
