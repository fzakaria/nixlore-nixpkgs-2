From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitsas: init at 2.3
Date: Tue, 09 Mar 2021 21:13:41 +0000
Message-ID: <115270.rc590723647@nixpkgs.nixlore.dev>
In-Reply-To: <115270.patch.8d75eaf225de@nixpkgs.nixlore.dev>
References: <115270@nixpkgs.nixlore.dev> <115270.patch.8d75eaf225de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115270#discussion_r590723647
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/kitsas/default.nix b/pkgs/applications/office/kitsas/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +mkDerivation rec {
> +  pname = "kitsas";
> +  version = "2.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "artoh";
> +    repo = "kitupiikki";
> +    rev = "v" + version;

```suggestion
    rev = "v${version}";
```
