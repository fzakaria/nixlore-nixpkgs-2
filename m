From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shellhub-agent: Add service and package expressions
Date: Sun, 22 Nov 2020 00:47:24 +0000
Message-ID: <104419.rc528262860@nixpkgs.nixlore.dev>
In-Reply-To: <104419.rc528258030@nixpkgs.nixlore.dev>
References: <104419@nixpkgs.nixlore.dev> <104419.rc528258030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104419#discussion_r528262860
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/shellhub-agent/default.nix b/pkgs/applications/networking/shellhub-agent/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +      command line (using any SSH client) or web-based user interface, designed
> +      as an alternative to _sshd_. Think ShellHub as centralized SSH for the the
> +      edge and cloud computing.
> +    '';
> +    homepage = "https://shellhub.io/";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ otavio ];
> +    platforms = platforms.unix;

Oh, good point. I fixed it and pushed it again.
