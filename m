From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meme-bingo-web: init at 0.2.0
Date: Thu, 31 Aug 2023 18:14:17 +0000
Message-ID: <252600.rc1312028729@nixpkgs.nixlore.dev>
In-Reply-To: <252600.patch.b4e151b9bcc5@nixpkgs.nixlore.dev>
References: <252600@nixpkgs.nixlore.dev> <252600.patch.b4e151b9bcc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252600#discussion_r1312028729
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/meme-bingo-web/default.nix b/pkgs/servers/web-apps/meme-bingo-web/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    domain = "codeberg.org";
> +    owner = "annaaurora";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-6hQra+10TaaQGzwiYfL+WHmGc6f0Hn8Tybd0lA5t0qc=";
> +  };
> +
> +  cargoSha256 = "sha256-/hBymxNAzyfapUL5Whkg4NBLA7Fc8A1npXEa9MXTAz4=";

```suggestion
  cargoHash = "sha256-/hBymxNAzyfapUL5Whkg4NBLA7Fc8A1npXEa9MXTAz4=";
```
