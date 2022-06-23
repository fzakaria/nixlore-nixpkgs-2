From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidal-hifi: init at 4.0.0
Date: Thu, 23 Jun 2022 17:00:42 +0000
Message-ID: <178758.rc905264284@nixpkgs.nixlore.dev>
In-Reply-To: <178758.patch.269f5c7ea050@nixpkgs.nixlore.dev>
References: <178758@nixpkgs.nixlore.dev> <178758.patch.269f5c7ea050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178758#discussion_r905264284
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tidal-hifi/default.nix b/pkgs/applications/audio/tidal-hifi/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    description = "The web version of Tidal running in electron with hifi support thanks to widevine";
> +    homepage = "https://github.com/Mastermindzh/tidal-hifi";
> +    changelog = "https://github.com/Mastermindzh/tidal-hifi/releases/tag/${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ alternateved ];
> +    platforms = [ "x86_64-linux" ];
> +  };
> +

```suggestion
```
