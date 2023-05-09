From: "ragingpastry" <ragingpastry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zarf: init at 0.26.2
Date: Tue, 09 May 2023 19:41:37 +0000
Message-ID: <228557.rc1189060525@nixpkgs.nixlore.dev>
In-Reply-To: <228557.rc1189043743@nixpkgs.nixlore.dev>
References: <228557@nixpkgs.nixlore.dev> <228557.rc1189043743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228557#discussion_r1189060525
X-GitHub-Login: ragingpastry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/zarf/default.nix b/pkgs/applications/networking/cluster/zarf/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  vendorHash = "sha256-vtfrcUKU4ELtJawJGugUxoQEgIZVjNNck8XzOyEWroo=";
> +  preBuild = ''
> +    mkdir -p build/ui
> +    touch build/ui/index.html
> +  '';
> +
> +  checkPhase = "";

Thanks! and yes. I'll make that change.
