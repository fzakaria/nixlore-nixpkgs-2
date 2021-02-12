From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: fix code snippet for installing Agda
Date: Fri, 12 Feb 2021 10:59:19 +0000
Message-ID: <110491.rc575143022@nixpkgs.nixlore.dev>
In-Reply-To: <110491.patch.4e8641a41505@nixpkgs.nixlore.dev>
References: <110491@nixpkgs.nixlore.dev> <110491.patch.4e8641a41505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110491#discussion_r575143022
X-GitHub-Login: alexarice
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

This seems very verbose to write out the whole thing 2 more times. Perhaps say that `agda` could be replaced with <insert appropriate expression> in the above expression
