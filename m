From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jf: init at 0.2.2
Date: Tue, 16 May 2023 01:09:39 +0000
Message-ID: <231809.rc1194495200@nixpkgs.nixlore.dev>
In-Reply-To: <231809.patch.8cc509d335b4@nixpkgs.nixlore.dev>
References: <231809@nixpkgs.nixlore.dev> <231809.patch.8cc509d335b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231809#discussion_r1194495200
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jf/default.nix b/pkgs/development/tools/jf/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sayanarijit";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-6x/WDsDHkQVjiere17XMY3lxG2M5bmTtdH1rMjii+NY=";
> +  };
> +
> +  cargoSha256 = "sha256-W8/6EiqevF7mX2cgdv9/USVnSVxQ/J6I3Cq/UJyZOxU=";

```suggestion
  cargoHash = "sha256-W8/6EiqevF7mX2cgdv9/USVnSVxQ/J6I3Cq/UJyZOxU=";
```
