From: "bpaulin" <bpaulin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinniped: init at 0.17.0
Date: Thu, 09 Jun 2022 05:36:47 +0000
Message-ID: <176882.rc893087658@nixpkgs.nixlore.dev>
In-Reply-To: <176882.rc892819428@nixpkgs.nixlore.dev>
References: <176882@nixpkgs.nixlore.dev> <176882.rc892819428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176882#discussion_r893087658
X-GitHub-Login: bpaulin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/pinniped/default.nix b/pkgs/applications/networking/cluster/pinniped/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  subPackages = "cmd/pinniped";
> +
> +  vendorSha256 = "sha256-8ohyyciL1ORYOxPu64W0jXASTv+vVZR8StutzbF9N4Y=";
> +
> +  meta = with lib; {
> +    description = "Pinniped is the easy, secure way to log in to your Kubernetes clusters.";

thanks, done
