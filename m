From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update lemmy UI
Date: Fri, 29 Oct 2021 10:10:59 +0000
Message-ID: <143611.rc739108619@nixpkgs.nixlore.dev>
In-Reply-To: <143611.patch.39cefdd4b4d0@nixpkgs.nixlore.dev>
References: <143611@nixpkgs.nixlore.dev> <143611.patch.39cefdd4b4d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143611#discussion_r739108619
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/lemmy/server.nix b/pkgs/servers/web-apps/lemmy/server.nix
> @@ -7,19 +7,22 @@
> [...]
>      repo = "lemmy";
>      rev = version;
> -    sha256 = "sha256-jhUpQ2f+b0BEXVfQOIujxam2PQA44wluUraJVJxL6LU=";
> +    sha256 = pinData.server-sha256;
>    };
>  
> -  cargoSha256 = "sha256-2i8zCwd33LtUKxOChx/SLP9sWMRmxGkKK8xzaJImMHM=";
> +  cargoSha256 = pinData.server-cargo-sha256;

```suggestion
  cargoSha256 = pinData.serverCargoSha256;
```
