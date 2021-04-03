From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpufetch: init at 0.94
Date: Sat, 03 Apr 2021 15:16:28 +0000
Message-ID: <118411.rc606675755@nixpkgs.nixlore.dev>
In-Reply-To: <118411.patch.96fc3c388026@nixpkgs.nixlore.dev>
References: <118411@nixpkgs.nixlore.dev> <118411.patch.96fc3c388026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118411#discussion_r606675755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cpufetch/default.nix b/pkgs/tools/misc/cpufetch/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner  = "Dr-Noob";
> +    repo   = "cpufetch";
> +    rev    = "v${version}";
> +    sha256 = "1gncgkhqd8bnz254qa30yyl10qm28dwx6aif0dwrj38z5ql40ck9";
> +  };
> +
> +  installPhase = ''
> +    mkdir "$out"

How are the files copied to $out?
