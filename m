From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] etebase-server: init at 0.7.0
Date: Wed, 02 Dec 2020 21:57:28 +0000
Message-ID: <104003.rc534508706@nixpkgs.nixlore.dev>
In-Reply-To: <104003.rc532993573@nixpkgs.nixlore.dev>
References: <104003@nixpkgs.nixlore.dev> <104003.rc532993573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104003#discussion_r534508706
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etebase/default.nix b/pkgs/servers/etebase/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p "$out/bin" "$out/lib"
> +    mkdir -p "$out/share/doc/${pname}"
> +    mkdir -p "$out/share/licenses/${pname}"
> +
> +    install -Dm644 "README.md" "$out/share/doc/${pname}/README.md"
> +    mv "example-configs" "$out/share/doc/${pname}/"

I'll look into it after I get the service running. Thanks for your feedback so far 🙂.
