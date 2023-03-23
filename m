From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.magic-trace: init at 1.1.0
Date: Thu, 23 Mar 2023 20:00:10 +0000
Message-ID: <222652.rc1146762096@nixpkgs.nixlore.dev>
In-Reply-To: <222652.patch.1d9610bb9330@nixpkgs.nixlore.dev>
References: <222652@nixpkgs.nixlore.dev> <222652.patch.1d9610bb9330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222652#discussion_r1146762096
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/magic-trace/default.nix b/pkgs/development/ocaml-modules/magic-trace/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  minimalOCamlVersion = "4.12";
> +  duneVersion = "3";
> +
> +  src = fetchFromGitHub {
> +    owner = "janestreet";
> +    repo = "magic-trace";
> +    rev = "${version}";

```suggestion
    rev = "v${version}";
```
