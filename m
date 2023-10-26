From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c2FmZQ: init at 0.4.8
Date: Thu, 26 Oct 2023 02:27:23 +0000
Message-ID: <258558.rc1372502764@nixpkgs.nixlore.dev>
In-Reply-To: <258558@nixpkgs.nixlore.dev>
References: <258558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258558#discussion_r1372502764
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c2/c2FmZQ/package.nix b/pkgs/by-name/c2/c2FmZQ/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "c2FmZQ";
> +    repo = "c2FmZQ";
> +    rev = "v${version}";
> +    hash = "sha256-kJRzIpYa25BoylArppXW/ioznS7hwmnynh0rO+LOg7w=";
> +  };
> +

Maybe a few `ldflags`?

https://github.com/c2FmZQ/c2FmZQ/blob/1bf878c2260975a5c54d76b41c0e366a7c8c3aa0/.github/workflows/release.yml#L62-L71

```suggestion

ldflags = [ "-s -w" ];

```
