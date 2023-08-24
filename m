From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marp-cli: init at 3.2.0
Date: Thu, 24 Aug 2023 00:52:09 +0000
Message-ID: <248107.rc1303673327@nixpkgs.nixlore.dev>
In-Reply-To: <248107.patch.189923f35110@nixpkgs.nixlore.dev>
References: <248107@nixpkgs.nixlore.dev> <248107.patch.189923f35110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248107#discussion_r1303673327
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/marp/default.nix b/pkgs/tools/typesetting/marp/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "About A CLI interface for Marp and Marpit based converters";
> +    homepage = "https://github.com/marp-team/marp-cli";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ GuillaumeDesforges ];
> +    platforms = nodejs.meta.platforms;
> +  };

```suggestion
    mainProgram = "marp";
  };
```

Super minor nit, but given this outputs a bin we should add a `meta.mainProgram` :)

Otherwise this looks good to me, thank you!
