From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gow: init at unstable-2023-02-08
Date: Mon, 28 Aug 2023 05:17:27 +0000
Message-ID: <223154.rc1306917731@nixpkgs.nixlore.dev>
In-Reply-To: <223154.patch.e992ea63a7f2@nixpkgs.nixlore.dev>
References: <223154@nixpkgs.nixlore.dev> <223154.patch.e992ea63a7f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223154#discussion_r1306917731
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gow/default.nix b/pkgs/development/tools/gow/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "gow";
> +  version = "unstable-2023-02-08";
> +
> +  src = fetchFromGitHub {
> +    owner = "mitranim";
> +    repo = pname;

```suggestion
    repo = "gow";
```
