From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oci-seccomp-bpf-hook: new at 1.2.0
Date: Mon, 17 Aug 2020 10:14:40 +0000
Message-ID: <95662.rc471379742@nixpkgs.nixlore.dev>
In-Reply-To: <95662.patch.b59e7c06c88d@nixpkgs.nixlore.dev>
References: <95662@nixpkgs.nixlore.dev> <95662.patch.b59e7c06c88d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95662#discussion_r471379742
X-GitHub-Login: zowoq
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

I don't think this should be added to the team as it is an OCI tool and not directly related to podman/cri-o.
