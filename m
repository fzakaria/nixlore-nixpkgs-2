From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbmark: init at 0.3
Date: Tue, 14 Dec 2021 22:44:25 +0000
Message-ID: <150584.rc769104286@nixpkgs.nixlore.dev>
In-Reply-To: <150584.rc768071917@nixpkgs.nixlore.dev>
References: <150584@nixpkgs.nixlore.dev> <150584.rc768071917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150584#discussion_r769104286
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fbmark/default.nix b/pkgs/tools/misc/fbmark/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with lib; {
> +    description = "Linux Framebuffer Benchmark";
> +    homepage = "https://github.com/caramelli/fbmark";
> +    license = licenses.gpl3Only;

@figsoda from where did you get that?

I opened an issue and asked for clarification: https://github.com/caramelli/fbmark/issues/2
