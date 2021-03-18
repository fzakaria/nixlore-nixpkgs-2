From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomobile: init at 2020-06-22
Date: Thu, 18 Mar 2021 14:17:17 +0000
Message-ID: <116747.rc596913299@nixpkgs.nixlore.dev>
In-Reply-To: <116747.rc596905341@nixpkgs.nixlore.dev>
References: <116747@nixpkgs.nixlore.dev> <116747.rc596905341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116747#discussion_r596913299
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/gomobile/default.nix b/pkgs/development/mobile/gomobile/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A tool for building and running mobile apps written in Go";
> +    longDescription = "Gomobile is a tool for building and running mobile apps written in Go.";
> +    homepage = "https://pkg.go.dev/golang.org/x/mobile/cmd/gomobile";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ jakubgs ];
> +    platforms = with platforms; linux ++ darwin;

Ah, good to know.
