From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracee: 0.11.0 -> 0.13.0
Date: Tue, 14 Mar 2023 09:30:17 +0000
Message-ID: <220216.rc1135248300@nixpkgs.nixlore.dev>
In-Reply-To: <220216.patch.27f407b4bbaf@nixpkgs.nixlore.dev>
References: <220216@nixpkgs.nixlore.dev> <220216.patch.27f407b4bbaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220216#discussion_r1135248300
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tracee/default.nix b/pkgs/tools/security/tracee/default.nix
> @@ -59,27 +56,33 @@ buildGoModule rec {
> [...]
> +    ln -s $legacy/bin/tracee-{ebpf,rules} $out/bin
> +    ln -s $share/share/tracee $out/share/tracee
>  
>      runHook postInstall
>    '';
>  
> -  doInstallCheck = true;
> +  doInstallCheck = false;

Isn't this the default?
