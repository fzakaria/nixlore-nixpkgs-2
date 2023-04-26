From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fusesoc: init at 1.12.0
Date: Wed, 26 Apr 2023 23:07:31 +0000
Message-ID: <215001.rc1178477339@nixpkgs.nixlore.dev>
In-Reply-To: <215001.patch.601006e6ba3f@nixpkgs.nixlore.dev>
References: <215001@nixpkgs.nixlore.dev> <215001.patch.601006e6ba3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215001#discussion_r1178477339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/okonomiyaki/default.nix b/pkgs/development/python-modules/okonomiyaki/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/enthought/okonomiyaki";
> +    description = "An experimental library aimed at consolidating a lot of low-level code used for Enthought's eggs";
> +    maintainers = with maintainers; [ genericnerdyusername ];
> +    license = licenses.bsd3;
> +  };
> +
> +}

```suggestion
  };
}
```
