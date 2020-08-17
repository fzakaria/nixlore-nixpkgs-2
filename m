From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oci-seccomp-bpf-hook: new at 1.2.0
Date: Mon, 17 Aug 2020 10:25:12 +0000
Message-ID: <95662.rc471385276@nixpkgs.nixlore.dev>
In-Reply-To: <95662.rc471379742@nixpkgs.nixlore.dev>
References: <95662@nixpkgs.nixlore.dev> <95662.rc471379742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95662#discussion_r471385276
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/oci-seccomp-bpf-hook/default.nix b/pkgs/applications/virtualization/oci-seccomp-bpf-hook/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/containers/oci-seccomp-bpf-hook";
> +    description = ''
> +      OCI hook to trace syscalls and generate a seccomp profile
> +    '';
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ] ++ teams.podman.members;

Not? I mean I can remove the team if you prefer it, but the hook would be used mostly from Podman and CRI-O from my point of view. :) My idea was to add the hook to the Podman and CRI-O wrappers later on…
