From: "MatthiasBenaets" <MatthiasBenaets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: init at 1.5.6
Date: Sun, 12 Jun 2022 18:37:29 +0000
Message-ID: <176819.rc895218006@nixpkgs.nixlore.dev>
In-Reply-To: <176819.patch.21afeba49f87@nixpkgs.nixlore.dev>
References: <176819@nixpkgs.nixlore.dev> <176819.patch.21afeba49f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176819#discussion_r895218006
X-GitHub-Login: MatthiasBenaets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fastfetch/default.nix b/pkgs/tools/misc/fastfetch/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];
> +
> +  src = fetchFromGitHub {
> +    owner = "LinusDierheimer";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-EmF/KnrtN0D25+1yMInwJXJV5mZrr/fK+eSFz4tZqT8=";

```suggestion
    hash = "sha256-oGS676M5lORnJa1NDmprAN0ZVwCE1mLBUjrQPxcy28I=";
```
