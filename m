From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pgadmin4: init at 5.4
Date: Mon, 05 Jul 2021 22:12:38 +0000
Message-ID: <128986.rc664141164@nixpkgs.nixlore.dev>
In-Reply-To: <128986.patch.47ebf4c490b1@nixpkgs.nixlore.dev>
References: <128986@nixpkgs.nixlore.dev> <128986.patch.47ebf4c490b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128986#discussion_r664141164
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/speaklater3/default.nix b/pkgs/development/python-modules/speaklater3/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  meta = with lib; {
> +    description = "Implements a lazy string for python useful for use with gettext";
> +    homepage = "https://github.com/mitsuhiko/speaklater";
> +    license = licenses.bsd0;
> +    maintainers = with maintainers; [ mkg20001 ];
> +  };
> +
> +}

```suggestion
  };
}
```
