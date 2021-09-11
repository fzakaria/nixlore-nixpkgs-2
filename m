From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] loksh: init at 6.9
Date: Sat, 11 Sep 2021 11:32:23 +0000
Message-ID: <137319.rc706601863@nixpkgs.nixlore.dev>
In-Reply-To: <137319.patch.3303ff68f2e6@nixpkgs.nixlore.dev>
References: <137319@nixpkgs.nixlore.dev> <137319.patch.3303ff68f2e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137319#discussion_r706601863
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/loksh/default.nix b/pkgs/shells/loksh/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    platforms = platforms.linux;
> +  };
> +
> +  passthru = {
> +    shellPath = "/bin/loksh";
> +  };
> +}
> +

```suggestion
  };
}
```
