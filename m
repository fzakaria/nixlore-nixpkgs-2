From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wargus: init at 2.4.3
Date: Sat, 02 Jan 2021 09:01:35 +0000
Message-ID: <98665.rc550861063@nixpkgs.nixlore.dev>
In-Reply-To: <98665.patch.50847e0b174a@nixpkgs.nixlore.dev>
References: <98665@nixpkgs.nixlore.dev> <98665.patch.50847e0b174a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98665#discussion_r550861063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/wargus/default.nix b/pkgs/games/wargus/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "wargus";
> +    repo = "wargus";
> +    rev = "v${version}";
> +    sha256 = "0dibm68jxaqzgzcyblfj2bmwyz9v5ax0njnnbvak7xjk1zlh11sx";
> +  };
> +
> +  nativeBuildInputs = [ cmake pkgconfig makeWrapper ];

```suggestion
  nativeBuildInputs = [ cmake pkg-config makeWrapper ];
```
