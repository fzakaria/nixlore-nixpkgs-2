From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojupyter: init at 0.3.2
Date: Tue, 24 Nov 2020 02:01:51 +0000
Message-ID: <103560.rc529129438@nixpkgs.nixlore.dev>
In-Reply-To: <103560.patch.fc4d8d7c6424@nixpkgs.nixlore.dev>
References: <103560@nixpkgs.nixlore.dev> <103560.patch.fc4d8d7c6424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103560#discussion_r529129438
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/clojupyter/default.nix b/pkgs/applications/editors/jupyter-kernels/clojupyter/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    cp "$uberjar" $out/share/clojupyter
> +  '';
> +
> +  # doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "A Jupyter kernel for Clojure";
> +    homepage = https://github.com/clojupyter/clojupyter;

```suggestion
    homepage = "https://github.com/clojupyter/clojupyter";
```
