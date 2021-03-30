From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init julia_16
Date: Tue, 30 Mar 2021 19:31:35 +0000
Message-ID: <118000.rc604376147@nixpkgs.nixlore.dev>
In-Reply-To: <118000.rc603864170@nixpkgs.nixlore.dev>
References: <118000@nixpkgs.nixlore.dev> <118000.rc603864170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118000#discussion_r604376147
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.6.nix b/pkgs/development/compilers/julia/1.6.nix
> @@ -0,0 +1,164 @@
> [...]
> +    site = "share/julia/site/v${majorVersion}.${minorVersion}";
> +  };
> +
> +  meta = {
> +    description = "High-level performance-oriented dynamical language for technical computing";
> +    homepage = "https://julialang.org/";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ raskin rob garrison ];

Should be addressed in abab198.
