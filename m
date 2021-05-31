From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jep: init at 3.9.1
Date: Mon, 31 May 2021 00:42:52 +0000
Message-ID: <124184.rc642153039@nixpkgs.nixlore.dev>
In-Reply-To: <124184.patch.1be939305a88@nixpkgs.nixlore.dev>
References: <124184@nixpkgs.nixlore.dev> <124184.patch.1be939305a88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124184#discussion_r642153039
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jep/default.nix b/pkgs/development/python-modules/jep/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    fi
> +
> +    exec ${jre}/bin/java -classpath "${placeholder "out"}/${python.sitePackages}/jep/jep-${version}.jar" -Djava.library.path="${placeholder "out"}/${python.sitePackages}/jep" jep.Run \$args
> +    EOF
> +  '';
> +
> +  meta = with lib; {
> +    description = "Jep embeds CPython in Java through JNI.";

See https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#submitting-changes

```suggestion
    description = "Tool for embedding CPython in Java through JNI";
```
