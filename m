From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Reinit typora
Date: Thu, 12 Oct 2023 22:09:28 +0000
Message-ID: <259450.rc1357494364@nixpkgs.nixlore.dev>
In-Reply-To: <259450.patch.9b4f78b7bad2@nixpkgs.nixlore.dev>
References: <259450@nixpkgs.nixlore.dev> <259450.patch.9b4f78b7bad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259450#discussion_r1357494364
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/typora/default.nix b/pkgs/applications/editors/typora/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +}:
> +
> +let
> +  pname = "typora";
> +  version = "1.7.5";
> +  src = fetchurl {
> +    url = "https://download.typora.io/linux/typora_${version}_amd64.deb";
> +    sha256 = "sha256-4Q+fx1kNu98+nxnI/7hLhE6zOdNsaAiAnW6xVd+hZOI=";

```suggestion
    hash = "sha256-4Q+fx1kNu98+nxnI/7hLhE6zOdNsaAiAnW6xVd+hZOI=";
```
