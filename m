From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-msrv: init at 0.4.0
Date: Fri, 30 Apr 2021 12:34:12 +0000
Message-ID: <120961.rc623841390@nixpkgs.nixlore.dev>
In-Reply-To: <120961.patch.f2523614c103@nixpkgs.nixlore.dev>
References: <120961@nixpkgs.nixlore.dev> <120961.patch.f2523614c103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120961#discussion_r623841390
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-msrv/default.nix b/pkgs/development/tools/rust/cargo-msrv/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  passthru = {
> +    updateScript = nix-update-script {
> +      attrPath = pname;
> +    };
> +  };
> +
> +  doCheck = false;

Why did you disable tests?
