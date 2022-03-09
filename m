From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracee: init at 0.7.0
Date: Wed, 09 Mar 2022 18:54:41 +0000
Message-ID: <163477.rc822979451@nixpkgs.nixlore.dev>
In-Reply-To: <163477.rc822962891@nixpkgs.nixlore.dev>
References: <163477@nixpkgs.nixlore.dev> <163477.rc822962891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163477#discussion_r822979451
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tracee/default.nix b/pkgs/tools/security/tracee/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +      Linux eBPF technology to trace your system and applications at runtime,
> +      and analyze collected events to detect suspicious behavioral patterns. It
> +      is delivered as a Docker image that monitors the OS and detects suspicious
> +      behavior based on a pre-defined set of behavioral patterns.
> +    '';
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ jk ];
> +    platforms = [ "x86_64-linux" ];

Another reason to use `buildGoModule`… so we have support for multiple architectures ^^
