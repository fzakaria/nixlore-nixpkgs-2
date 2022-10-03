From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tomlplusplus: init at 3.2.0
Date: Mon, 03 Oct 2022 11:15:40 +0000
Message-ID: <193038.rc985667181@nixpkgs.nixlore.dev>
In-Reply-To: <193038.patch.af411622fd0e@nixpkgs.nixlore.dev>
References: <193038@nixpkgs.nixlore.dev> <193038.patch.af411622fd0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193038#discussion_r985667181
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tomlplusplus/default.nix b/pkgs/development/libraries/tomlplusplus/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "marzer";
> +    repo = pname;
> +    rev = "4b166b69f28e70a416a1a04a98f365d2aeb90de8";
> +    hash = "sha256-nohO4eySs73BSgjvq+uzybiE5lw2rFY5YqGbl/oqGek=";
> +  };
> +
> +  nativeBuildInputs = [ meson cmake pkg-config ninja ];

```suggestion
  nativeBuildInputs = [ meson ninja ];
```
