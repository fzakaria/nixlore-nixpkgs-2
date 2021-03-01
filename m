From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: fix code snippet for installing Agda
Date: Mon, 01 Mar 2021 14:33:10 +0000
Message-ID: <110491.rc584757604@nixpkgs.nixlore.dev>
In-Reply-To: <110491.rc575143022@nixpkgs.nixlore.dev>
References: <110491@nixpkgs.nixlore.dev> <110491.rc575143022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110491#discussion_r584757604
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -2,34 +2,126 @@
> [...]
> +  myAgda = agda.withPackages [
> +    agdaPackages.standard-library
> +  ];
> +in stdenv.mkDerivation {
> +  name = "my-project-env";
> +  buildInputs = [ myAgda ];
> +}
>  ```

Removed the tutorialish part.
