From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] profetch: init at 0.1.6
Date: Fri, 13 Aug 2021 14:44:40 +0000
Message-ID: <133616.rc688569546@nixpkgs.nixlore.dev>
In-Reply-To: <133616.patch.61bae5655709@nixpkgs.nixlore.dev>
References: <133616@nixpkgs.nixlore.dev> <133616.patch.61bae5655709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133616#discussion_r688569546
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/profetch/default.nix b/pkgs/tools/misc/profetch/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "RustemB";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1clh3l50wz6mlrw9kx0wh2bbhnz6bsksyh4ngz7givv4y3g9m702";
> +  };
> +
> +  buildInputs = [ gprolog ];

```suggestion
  nativeBuildInputs = [ gprolog ];
```
