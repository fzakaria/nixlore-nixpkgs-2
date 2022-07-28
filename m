From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k6: 0.38.3 -> 0.39.0
Date: Thu, 28 Jul 2022 08:35:09 +0000
Message-ID: <182772.rc931937069@nixpkgs.nixlore.dev>
In-Reply-To: <182772.rc928556555@nixpkgs.nixlore.dev>
References: <182772@nixpkgs.nixlore.dev> <182772.rc928556555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182772#discussion_r931937069
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/k6/default.nix b/pkgs/development/tools/k6/default.nix
> @@ -1,26 +1,34 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +
>    doInstallCheck = true;
>    installCheckPhase = ''
>      $out/bin/k6 version | grep ${version} > /dev/null
>    '';
>  
> +  postInstall = ''

Thanks @smancill @Mic92, will keep in mind to refactor my packages.
