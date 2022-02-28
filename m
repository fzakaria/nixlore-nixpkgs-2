From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libwbxml: init at 0.11.7
Date: Mon, 28 Feb 2022 04:24:39 +0000
Message-ID: <162075.rc815571369@nixpkgs.nixlore.dev>
In-Reply-To: <162075.patch.f44738730cac@nixpkgs.nixlore.dev>
References: <162075@nixpkgs.nixlore.dev> <162075.patch.f44738730cac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162075#discussion_r815571369
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libwbxml/default.nix b/pkgs/development/libraries/libwbxml/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "sha256:1b81rbkd28d9059vh8n5gql73crp8h7av67kkmr6lhicl08fv2xx";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ expat ];
> +
> +  patchPhase = ''
> +    sed -i 's/^SET.*$//' ../source/cmake/CMakeLists.txt

```suggestion
    sed -i 's/^SET.*$//' cmake/CMakeLists.txt
```
