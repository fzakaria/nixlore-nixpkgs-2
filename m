From: "akkesm" <akkesm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passky-desktop: 7.1.0 -> 8.1.1
Date: Wed, 04 Oct 2023 23:14:25 +0000
Message-ID: <207730.rc1346571937@nixpkgs.nixlore.dev>
In-Reply-To: <207730.rc1286377748@nixpkgs.nixlore.dev>
References: <207730@nixpkgs.nixlore.dev> <207730.rc1286377748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207730#discussion_r1346571937
X-GitHub-Login: akkesm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/passky-desktop/default.nix b/pkgs/applications/misc/passky-desktop/default.nix
> @@ -1,59 +1,66 @@
> [...]
> -    downloadPage = "https://github.com/Rabbit-Company/Passky-Desktop/releases";
> -    license = licenses.gpl3Only;
> -    maintainers = with maintainers; [ akkesm ];
> -    platforms = builtins.attrNames srcs;
> +  src = fetchFromGitHub {
> +    owner = "Rabbit-Company";
> +    repo = "Passky-Desktop";
> +    rev = "v${version}";

Done, thanks.
