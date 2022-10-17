From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimbus: init at 23.2.0
Date: Mon, 17 Oct 2022 18:21:54 +0000
Message-ID: <193216.rc997377399@nixpkgs.nixlore.dev>
In-Reply-To: <193216.patch.7f114675cc89@nixpkgs.nixlore.dev>
References: <193216@nixpkgs.nixlore.dev> <193216.patch.7f114675cc89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193216#discussion_r997377399
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/nimbus/default.nix b/pkgs/applications/blockchains/nimbus/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +      While it's optimised for embedded systems and resource-restricted devices --
> +      including Raspberry Pis, its low resource usage also makes it an excellent choice
> +      for any server or desktop (where it simply takes up fewer resources).
> +    '';
> +    branch = "stable";
> +    license = with licenses; [ asl20 mit ];
> +    maintainers = with maintainers; [ jakubgs ];
> +    platforms = with platforms; x86_64 ++ arm ++ aarch64;

Is there a reason to limit this to only these three architectures?
