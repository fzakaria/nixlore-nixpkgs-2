From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] juniper: init at 2.3.0
Date: Wed, 17 Mar 2021 08:43:13 +0000
Message-ID: <116576.rc595813569@nixpkgs.nixlore.dev>
In-Reply-To: <116576.patch.ddb3399c3ab9@nixpkgs.nixlore.dev>
References: <116576@nixpkgs.nixlore.dev> <116576.patch.ddb3399c3ab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116576#discussion_r595813569
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/juniper/default.nix b/pkgs/development/compilers/juniper/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    echo -e "#!/bin/sh\n\n${mono}/bin/mono $out/Juniper.exe \$@" > $out/bin/juniper
> +    chmod +x $out/bin/juniper
> +  '';
> +
> +  meta = with lib; {
> +    description = "Functional reactive programming language for programming Arduino";
> +    longDescription = ''
> +      Juniper targets Arduino and supports many features typical of functional programming languages, including algebraic data types, tuples, records, pattern matching, immutable data structures, parametric polymorphic functions, and anonymous functions (lambdas). Some imperative programming concepts are also present in Juniper, such as for, while and do while loops, the ability to mark variables as mutable, and mutable references.

```suggestion
      Juniper targets Arduino and supports many features typical of functional programming languages, including algebraic data types, tuples, records,
      pattern matching, immutable data structures, parametric polymorphic functions, and anonymous functions (lambdas).
      Some imperative programming concepts are also present in Juniper, such as for, while and do while loops, the ability to mark variables as mutable, and mutable references.
```
