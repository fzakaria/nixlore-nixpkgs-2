From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgnord: init at 0.1.10
Date: Fri, 30 Dec 2022 21:04:37 +0000
Message-ID: <208333.rc1059519369@nixpkgs.nixlore.dev>
In-Reply-To: <208333.patch.deead5ccfa24@nixpkgs.nixlore.dev>
References: <208333@nixpkgs.nixlore.dev> <208333.patch.deead5ccfa24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208333#discussion_r1059519369
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/wgnord/default.nix b/pkgs/applications/networking/wgnord/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    rev = version;
> +    hash = "sha256-T7dAEgi4tGvrzBABGLzKHhpCx0bxSCtTVI5iJJqJGlE=";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postPatch = ''
> +    substituteInPlace ${pname} \

```suggestion
    substituteInPlace wgnord \
```
