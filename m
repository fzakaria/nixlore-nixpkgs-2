From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: init at 6.3
Date: Thu, 13 Jan 2022 12:54:16 +0000
Message-ID: <154764.rc783930458@nixpkgs.nixlore.dev>
In-Reply-To: <154764.r851662817@nixpkgs.nixlore.dev>
References: <154764@nixpkgs.nixlore.dev> <154764.r851662817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154764#discussion_r783930458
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
