From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] citron: init at 0.15.0
Date: Fri, 25 Aug 2023 13:24:22 +0000
Message-ID: <250939.rc1305656842@nixpkgs.nixlore.dev>
In-Reply-To: <250939.rc1305595152@nixpkgs.nixlore.dev>
References: <250939@nixpkgs.nixlore.dev> <250939.rc1305595152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250939#discussion_r1305656842
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/citron/default.nix b/pkgs/tools/misc/citron/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  nativeBuildInputs = [ installShellFiles pkg-config ];
> +
> +  postInstall = ''
> +    installManPage doc/citron.1
> +  '';
> +
> +  meta = with lib; {

Could I ask about the motivation behind these changes?
