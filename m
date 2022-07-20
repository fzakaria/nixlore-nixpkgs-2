From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opensearch: init at 2.5.0
Date: Wed, 20 Jul 2022 18:42:23 +0000
Message-ID: <175000.rc925946874@nixpkgs.nixlore.dev>
In-Reply-To: <175000.rc925807926@nixpkgs.nixlore.dev>
References: <175000@nixpkgs.nixlore.dev> <175000.rc925807926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175000#discussion_r925946874
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/opensearch/default.nix b/pkgs/servers/search/opensearch/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +    wrapProgram $out/bin/opensearch-plugin --set JAVA_HOME "${jre_headless}"
> +  '';
> +
> +  meta = {
> +    description = "Open Source, Distributed, RESTful Search Engine";
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.unix;

I am working on macbook.. Deleting the jre in zip and using own works good :)
