From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojupyter: init at 0.3.2
Date: Tue, 24 Nov 2020 17:04:04 +0000
Message-ID: <103560.rc529736299@nixpkgs.nixlore.dev>
In-Reply-To: <103560.rc529127965@nixpkgs.nixlore.dev>
References: <103560@nixpkgs.nixlore.dev> <103560.rc529127965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103560#discussion_r529736299
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/clojupyter/default.nix b/pkgs/applications/editors/jupyter-kernels/clojupyter/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  outputHash = "136r6mr231d9wk86q1795wjcd1kw234f8j298c8pfyf4h262sywj";
> +  outputHashAlgo = "sha256";
> +  outputHashMode = "recursive";
> +
> +  src = fetchFromGitHub {
> +    owner = "clojupyter";
> +    repo = "clojupyter";
> +    rev = "49b9a41baf7ab284944892ea40939e5e53e6c38e";

Done
