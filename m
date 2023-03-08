From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-auditable: 0.6.0 -> 0.6.1
Date: Wed, 08 Mar 2023 11:28:15 +0000
Message-ID: <219901.rc1129288722@nixpkgs.nixlore.dev>
In-Reply-To: <219901.patch.4a3699c08b51@nixpkgs.nixlore.dev>
References: <219901@nixpkgs.nixlore.dev> <219901.patch.4a3699c08b51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219901#discussion_r1129288722
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/cargo-auditable.nix b/pkgs/development/compilers/rust/cargo-auditable.nix
> @@ -37,4 +42,12 @@ in
> [...]
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +  ];
> +
> +  postInstall = ''
> +    installManPage cargo-auditable/cargo-auditable.1
> +  '';

I don't know if it matters if this is in the bootstrap version or not. Probably not to much.
