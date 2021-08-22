From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filtron: init at 0.2.0
Date: Sun, 22 Aug 2021 16:44:38 +0000
Message-ID: <93181.rc693527623@nixpkgs.nixlore.dev>
In-Reply-To: <93181.patch.64de340d726c@nixpkgs.nixlore.dev>
References: <93181@nixpkgs.nixlore.dev> <93181.patch.64de340d726c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93181#discussion_r693527623
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/filtron/default.nix b/pkgs/servers/filtron/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    description = "Reverse HTTP proxy to filter requests by different rules.";
> +    homepage = "https://github.com/asciimoo/filtron";
> +    license = licenses.agpl3;
> +    maintainers = [ maintainers.dasj19 ];
> +    platforms = platforms.linux;
> +  };
> +
> +}

```suggestion
  };
}
```
