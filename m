From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powercap: init at 0.3.1
Date: Wed, 10 Mar 2021 19:06:59 +0000
Message-ID: <115806.rc591794281@nixpkgs.nixlore.dev>
In-Reply-To: <115806.patch.84ec3af8024a@nixpkgs.nixlore.dev>
References: <115806@nixpkgs.nixlore.dev> <115806.patch.84ec3af8024a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115806#discussion_r591794281
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/powercap/default.nix b/pkgs/os-specific/linux/powercap/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "powercap";
> +    repo = "powercap";
> +    rev = version;
> +    sha256 = "0f1sg1zsskcfralg9khwq7lmz25gvnyknza3bb0hmh1a9lw0jhdn";
> +  };
> +
> +  buildInputs = [ cmake ];

```suggestion
  nativeBuildInputs = [ cmake ];
```
