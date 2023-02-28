From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beebeep: init at 5.8.4
Date: Tue, 28 Feb 2023 14:37:43 +0000
Message-ID: <214118.rc1120167631@nixpkgs.nixlore.dev>
In-Reply-To: <214118.patch.d1380c07b153@nixpkgs.nixlore.dev>
References: <214118@nixpkgs.nixlore.dev> <214118.patch.d1380c07b153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214118#discussion_r1120167631
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/beebeep/default.nix b/pkgs/applications/office/beebeep/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    sha256 = "sha256-Bi9vsPYB/jmtSLLnj2L0rOeDYz8epwNJs60kgU9kDYA=";
> +  };
> +
> +  nativeBuildInputs = [
> +    wrapQtAppsHook
> +  ];
> +
> +  buildInputs = with pkgs; [

```suggestion
  buildInputs = [
```
