From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiln: init at 0.2.1
Date: Tue, 01 Jun 2021 18:19:13 +0000
Message-ID: <125268.rc643379180@nixpkgs.nixlore.dev>
In-Reply-To: <125268.patch.40888fda3189@nixpkgs.nixlore.dev>
References: <125268@nixpkgs.nixlore.dev> <125268.patch.40888fda3189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125268#discussion_r643379180
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kiln/default.nix b/pkgs/applications/misc/kiln/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  vendorSha256 = "sha256-bMpzebwbVHAbBtw0uuGyWd4wnM9z6tlsEQN4S/iucgk=";
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    # we use make instead of go build
> +    runHook postBuild
> +  '';

```suggestion
  doBuild = false;
```
