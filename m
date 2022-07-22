From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanata: init at 1.0.5
Date: Fri, 22 Jul 2022 21:14:33 +0000
Message-ID: <182358.rc927992396@nixpkgs.nixlore.dev>
In-Reply-To: <182358.patch.018dadc99212@nixpkgs.nixlore.dev>
References: <182358@nixpkgs.nixlore.dev> <182358.patch.018dadc99212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182358#discussion_r927992396
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/kanata/default.nix b/pkgs/tools/system/kanata/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-sL9hP+222i8y0sK3ZEx66yXBTgZp5ewoPUlZS4XnphY=";
> +  };
> +
> +  cargoHash = "sha256-uhN1UdwtU0C0/lpxUYoCcMLABFTPNO5wKsIGOBnFpzw=";
> +
> +  buildFeatures = lib.lists.optional withCmd "cmd";

```suggestion
  buildFeatures = lib.optional withCmd "cmd";
```
