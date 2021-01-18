From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] asdf-vm: init at 0.7.8, fn-cli: init at 0.5.99
Date: Mon, 18 Jan 2021 17:30:27 +0000
Message-ID: <92924.rc559715470@nixpkgs.nixlore.dev>
In-Reply-To: <92924.r570681937@nixpkgs.nixlore.dev>
References: <92924@nixpkgs.nixlore.dev> <92924.r570681937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92924#discussion_r559715470
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/fn-cli/default.nix b/pkgs/applications/networking/cluster/fn-cli/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    description = "Command-line tool for the fn project";
> +    homepage = https://fnproject.io;
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.c4605 ];
> +    platforms = platforms.windows
> +             ++ platforms.linux
> +             ++ platforms.darwin;
> +  };

```suggestion
  };
```

redundant
