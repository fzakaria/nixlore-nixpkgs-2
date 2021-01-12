From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ultralist: rename from todolist, update
Date: Tue, 12 Jan 2021 13:40:27 +0000
Message-ID: <100447.rc555776365@nixpkgs.nixlore.dev>
In-Reply-To: <100447.patch.33cc60dc3414@nixpkgs.nixlore.dev>
References: <100447@nixpkgs.nixlore.dev> <100447.patch.33cc60dc3414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100447#discussion_r555776365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ultralist/default.nix b/pkgs/applications/misc/ultralist/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  vendorSha256 = null;
> +
> +  src = fetchFromGitHub {
> +    owner = "ultralist";
> +    repo = "ultralist";
> +    rev = version;
> +    sha256 = "09kgf83jn5k35lyrnyzbsy0l1livzmy292qmlbx5dkdpaq5wxnmp";
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "ultralist";
    repo = "ultralist";
    rev = version;
    sha256 = "09kgf83jn5k35lyrnyzbsy0l1livzmy292qmlbx5dkdpaq5wxnmp";
  };

  vendorSha256 = null;
```
