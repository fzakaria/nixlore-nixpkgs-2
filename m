From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] efm-langserver: init at 0.0.31
Date: Sat, 26 Jun 2021 16:08:17 +0000
Message-ID: <121384.rc659186155@nixpkgs.nixlore.dev>
In-Reply-To: <121384.patch.75c3a68e2269@nixpkgs.nixlore.dev>
References: <121384@nixpkgs.nixlore.dev> <121384.patch.75c3a68e2269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121384#discussion_r659186155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/efm-langserver/default.nix b/pkgs/development/tools/efm-langserver/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  subPackages = [ "." ];
> +
> +  meta = with lib; {
> +    description = "General purpose Language Server";
> +    maintainers = with maintainers; [ Philipp-M ];
> +    homepage = "https://github.com/mattn/efm-langserver";
> +    license = licenses.mit;
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
```
