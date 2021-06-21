From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cobalt: init at 0.16.5
Date: Mon, 21 Jun 2021 10:30:57 +0000
Message-ID: <127624.rc655261537@nixpkgs.nixlore.dev>
In-Reply-To: <127624.patch.772e675ea08b@nixpkgs.nixlore.dev>
References: <127624@nixpkgs.nixlore.dev> <127624.patch.772e675ea08b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127624#discussion_r655261537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cobalt/default.nix b/pkgs/applications/misc/cobalt/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  meta = with lib; {
> +    description = "Static site generator written in Rust";
> +    homepage = "https://github.com/cobalt-org/cobalt.rs/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ethancedwards8 ];
> +  };
> +
> +}

```suggestion
  };
}
```
