From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-vendor: init at 1.2.0
Date: Wed, 26 May 2021 01:13:58 +0000
Message-ID: <124422.rc639334652@nixpkgs.nixlore.dev>
In-Reply-To: <124422.patch.6b304b4a113e@nixpkgs.nixlore.dev>
References: <124422@nixpkgs.nixlore.dev> <124422.patch.6b304b4a113e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124422#discussion_r639334652
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-vendor/default.nix b/pkgs/applications/version-management/git-and-tools/git-vendor/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    '';
> +    homepage = "https://github.com/brettlangdon/git-vendor";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.Profpatsch ];
> +    platforms = lib.platforms.all;
> +  };
> +
> +}

```suggestion
  };
}
```
