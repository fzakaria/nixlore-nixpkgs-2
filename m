From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frr: init at 7.5.1
Date: Thu, 27 May 2021 01:50:59 +0000
Message-ID: <124506.rc640233064@nixpkgs.nixlore.dev>
In-Reply-To: <124506@nixpkgs.nixlore.dev>
References: <124506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124506#discussion_r640233064
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/frr/libyang.nix b/pkgs/servers/frr/libyang.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = "1.0.225";
> +  src = fetchFromGitHub {
> +    owner = "CESNET";
> +    repo = "libyang";
> +    rev = "v${version}";
> +    sha256 = "1f00j7jyszcz9zx41w3amm54sk6qq5m5lzkdkxg79pl1n1r69yr4";
> +  };
> +  nativeBuildInputs = [ cmake pkg-config ];

```suggestion
  version = "1.0.225";

  src = fetchFromGitHub {
    owner = "CESNET";
    repo = "libyang";
    rev = "v${version}";
    sha256 = "1f00j7jyszcz9zx41w3amm54sk6qq5m5lzkdkxg79pl1n1r69yr4";
  };

  nativeBuildInputs = [ cmake pkg-config ];
```
