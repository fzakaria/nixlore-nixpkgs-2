From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq_kernel: init at 1.6.0
Date: Wed, 14 Dec 2022 01:00:17 +0000
Message-ID: <171202.rc1047903132@nixpkgs.nixlore.dev>
In-Reply-To: <171202.rc906114143@nixpkgs.nixlore.dev>
References: <171202@nixpkgs.nixlore.dev> <171202.rc906114143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171202#discussion_r1047903132
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/coq/kernel.nix b/pkgs/applications/editors/jupyter-kernels/coq/kernel.nix
> @@ -0,0 +1,31 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/EugeneLoy/coq_jupyter";
> +    description = "Jupyter kernel for Coq";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ thomasjm ];
> +    platforms = platforms.all;

Done
