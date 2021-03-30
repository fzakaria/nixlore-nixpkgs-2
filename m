From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgo-client: init at 4.6.2
Date: Tue, 30 Mar 2021 07:56:29 +0000
Message-ID: <118009.rc603866923@nixpkgs.nixlore.dev>
In-Reply-To: <118009.patch.853f7b8a9bdd@nixpkgs.nixlore.dev>
References: <118009@nixpkgs.nixlore.dev> <118009.patch.853f7b8a9bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118009#discussion_r603866923
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/pgo-client/default.nix b/pkgs/applications/networking/cluster/pgo-client/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "CrunchyData";
> +    repo = "postgres-operator";
> +    sha256 = "sha256-zPFsLKbuVq2wMjFsqjBGiatPBwGR/X6q3mj8o5BE+r0=";
> +  };
> +
> +  vendorSha256 = "sha256-DU1kc7YDQ+denj6tHVGt79s494aBFZ2KM7PVSn951KI=";
> +
> +  subPackages = "cmd/pgo";

```suggestion
  subPackages = [ "cmd/pgo" ];
```
