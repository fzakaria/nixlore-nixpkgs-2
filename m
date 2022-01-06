From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agdaPackages.generics: Init at 1.0.1
Date: Thu, 06 Jan 2022 18:41:41 +0000
Message-ID: <153757.rc779774256@nixpkgs.nixlore.dev>
In-Reply-To: <153757.patch.aa235ae0d70f@nixpkgs.nixlore.dev>
References: <153757@nixpkgs.nixlore.dev> <153757.patch.aa235ae0d70f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153757#discussion_r779774256
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/generics/default.nix b/pkgs/development/libraries/agda/generics/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  everythingFile = "./README.agda";
> +
> +  meta = with lib; {
> +    description =
> +      "Library for datatype-generic programming in Agda";
> +    homepage = src.meta.homepage;
> +    license = licenses.publicDomain; # FIXME this isn't clear yet

I could not find a license. See https://github.com/flupe/generics/issues/5
