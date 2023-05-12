From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hugegraph: init at 1.0.0
Date: Fri, 12 May 2023 09:53:30 +0000
Message-ID: <200756.rc1192163043@nixpkgs.nixlore.dev>
In-Reply-To: <200756.patch.ae274736203e@nixpkgs.nixlore.dev>
References: <200756@nixpkgs.nixlore.dev> <200756.patch.ae274736203e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200756#discussion_r1192163043
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/janusgraph/unwrapped.nix b/pkgs/servers/nosql/janusgraph/unwrapped.nix
> @@ -0,0 +1,103 @@
> [...]
> +    owner = "JanusGraph";
> +    repo = "janusgraph";
> +    rev = "v${version}";
> +    inherit hash;
> +  };
> +  fetchedMavenDeps = fetchedMavenDeps finalAttrs;
> +
> +  meta = with lib; {

meta should be last in the file
