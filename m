From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csvq: init at 1.17.11
Date: Sun, 29 Jan 2023 00:39:31 +0000
Message-ID: <212722.rc1089839365@nixpkgs.nixlore.dev>
In-Reply-To: <212722.rc1089838261@nixpkgs.nixlore.dev>
References: <212722@nixpkgs.nixlore.dev> <212722.rc1089838261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212722#discussion_r1089839365
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/csvq/default.nix b/pkgs/development/tools/csvq/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "SQL-like query language for CSV";
> +    homepage = "https://mithrandie.github.io/csvq/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ tomodachi94 ];
> +    platforms = platforms.linux ++ platforms.darwin;

Done.
