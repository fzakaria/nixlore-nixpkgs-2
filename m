From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rojo: init at 7.2.1
Date: Fri, 15 Jul 2022 00:44:14 +0000
Message-ID: <181022.rc921716974@nixpkgs.nixlore.dev>
In-Reply-To: <181022.patch.fd52dd07804b@nixpkgs.nixlore.dev>
References: <181022@nixpkgs.nixlore.dev> <181022.patch.fd52dd07804b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181022#discussion_r921716974
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rojo/default.nix b/pkgs/development/tools/rojo/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rojo-rbx";
> +    repo = "rojo";
> +    rev = "v${version}";
> +    sha256 = "sha256-Kmq/lBwayYkFU4mbjExj7M9wpg59OkIiTc+2ZrwpuBc=";
> +    fetchSubmodules = true;
> +  };
> +  cargoSha256 = "sha256-qx6Ja0DMe4cEmDSpovtY9T3+0nJS9XivR92K3UKgacE=";

```suggestion

  cargoSha256 = "sha256-qx6Ja0DMe4cEmDSpovtY9T3+0nJS9XivR92K3UKgacE=";
```
