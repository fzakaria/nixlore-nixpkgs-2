From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bupstash: init at 0.6.4
Date: Thu, 07 Jan 2021 09:58:44 +0000
Message-ID: <108638.rc553225493@nixpkgs.nixlore.dev>
In-Reply-To: <108638.patch.0380ee437b95@nixpkgs.nixlore.dev>
References: <108638@nixpkgs.nixlore.dev> <108638.patch.0380ee437b95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108638#discussion_r553225493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/bupstash/default.nix b/pkgs/tools/backup/bupstash/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  installPhase = ''
> +    mkdir -p "$out"/{bin,share/man}
> +    cp doc/man/*.1 "$out"/share/man
> +    cp doc/man/*.7 "$out"/share/man
> +    cp target/release/bupstash "$out"/bin
> +  '';
> +
> +  doCheck = false;

Why did you disable tests?
