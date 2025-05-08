From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beetsPackages.filetote: init at 1.0.1
Date: Thu, 08 May 2025 16:43:42 +0000
Message-ID: <257943.rc2080089629@nixpkgs.nixlore.dev>
In-Reply-To: <257943.patch.1430e94237ef@nixpkgs.nixlore.dev>
References: <257943@nixpkgs.nixlore.dev> <257943.patch.1430e94237ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257943#discussion_r2080089629
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/plugins/filetote.nix b/pkgs/tools/audio/beets/plugins/filetote.nix
> @@ -0,0 +1,90 @@
> [...]
> +  pname = "beets-filetote";
> +  version = "1.0.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "gtronset";
> +    repo = "beets-filetote";
> +    rev = "v${version}";

Using `tag` instead of `rev` here prevents issues if a branch with the same name is created.
