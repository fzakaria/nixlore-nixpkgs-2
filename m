From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tvm: init at 0.7.0
Date: Thu, 26 Nov 2020 18:24:18 +0000
Message-ID: <101728.rc531181047@nixpkgs.nixlore.dev>
In-Reply-To: <101728.patch.2eafe0ca1c30@nixpkgs.nixlore.dev>
References: <101728@nixpkgs.nixlore.dev> <101728.patch.2eafe0ca1c30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101728#discussion_r531181047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tvm/default.nix b/pkgs/development/compilers/tvm/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "apache";
> +    repo = "incubator-tvm";
> +    rev = "v${version}";
> +    fetchSubmodules = true;
> +    sha256 = "0qflpd3lw0jslyk5lqpv2v42lkqs8mkvnn6i3fdms32iskdfk6p5";
> +  };
> +  nativeBuildInputs = [ cmake ];

```suggestion
  };

  nativeBuildInputs = [ cmake ];
```
