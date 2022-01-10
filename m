From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Mon, 10 Jan 2022 19:47:56 +0000
Message-ID: <99330.rc781500337@nixpkgs.nixlore.dev>
In-Reply-To: <99330.patch.0202ad1ef92e@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev> <99330.patch.0202ad1ef92e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#discussion_r781500337
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jdt-language-server/default.nix b/pkgs/development/tools/jdt-language-server/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +      #     This can be overidden by specifying -configuration to the wrapper.
> +      #   -data:
> +      #     The application stores runtime data here. We set this to <cache-dir>/$PWD
> +      #     so that projects don't collide with each other.
> +      #     This can be overidden by specifying -configuration to the wrapper.
> +      #
> +      # Java options, such as -Xms and Xmx can be specified by setting JAVA_OPTS.
> +      makeWrapper ${jdk15}/bin/java $out/bin/jdt-language-server \

```suggestion
      makeWrapper ${jdk}/bin/java $out/bin/jdt-language-server \
```
