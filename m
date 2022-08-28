From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: init at 5.0.3
Date: Sun, 28 Aug 2022 20:50:26 +0000
Message-ID: <186112.rc956780197@nixpkgs.nixlore.dev>
In-Reply-To: <186112.patch.f948d14139f4@nixpkgs.nixlore.dev>
References: <186112@nixpkgs.nixlore.dev> <186112.patch.f948d14139f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186112#discussion_r956780197
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/manticoresearch/default.nix b/pkgs/servers/search/manticoresearch/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    repo = "columnar";
> +    rev = "b211815f";
> +    sha256 = "sha256-7oWqa1P1sGUkaTuMLWz36KhR42SjEWQo/4g+JKAsJOU=";
> +  }; in
> +
> +stdenv.mkDerivation rec {
> +  version = "5.0.2";
> +  pname = "manticoresearch";

```suggestion
  pname = "manticoresearch";
  version = "5.0.2";
```
