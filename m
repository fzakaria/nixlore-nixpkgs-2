From: "developer-guy" <developer-guy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slsa-verifier: init at 2.0.1
Date: Tue, 14 Mar 2023 16:05:42 +0000
Message-ID: <220670.rc1135799251@nixpkgs.nixlore.dev>
In-Reply-To: <220670.rc1135215446@nixpkgs.nixlore.dev>
References: <220670@nixpkgs.nixlore.dev> <220670.rc1135215446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220670#discussion_r1135799251
X-GitHub-Login: developer-guy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/slsa-verifier/default.nix b/pkgs/tools/security/slsa-verifier/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  tags = [ "netgo" ];
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-buildid="
> +    "-X sigs.k8s.io/release-utils/version.gitVersion=${version}"
> +];

thanks, fixed.
