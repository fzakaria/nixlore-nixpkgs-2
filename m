From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cel-go: init at 0.17.1
Date: Sun, 13 Aug 2023 13:23:29 +0000
Message-ID: <248561.rc1292789051@nixpkgs.nixlore.dev>
In-Reply-To: <248561.rc1292680895@nixpkgs.nixlore.dev>
References: <248561@nixpkgs.nixlore.dev> <248561.rc1292680895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248561#discussion_r1292789051
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cel-go/default.nix b/pkgs/development/interpreters/cel-go/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ldflags = [ "-s" "-w" ];
> +
> +  postInstall = ''
> +    mv $out/bin/{main,cel-go}
> +  '';
> +
> +  meta = with lib; {
> +    description = "Fast, portable, non-Turing complete expression evaluation with gradual typing (Go";

oops I missed that
