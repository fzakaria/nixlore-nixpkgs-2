From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwru: init at 1.0.0
Date: Sun, 23 Jul 2023 20:19:10 +0000
Message-ID: <243638.rc1271553059@nixpkgs.nixlore.dev>
In-Reply-To: <243638.rc1265402416@nixpkgs.nixlore.dev>
References: <243638@nixpkgs.nixlore.dev> <243638.rc1265402416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243638#discussion_r1271553059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pwru/default.nix b/pkgs/tools/networking/pwru/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "cilium";
> +    repo = "pwru";
> +    rev = "v${version}";
> +    hash = "sha256-9UMuHDPDL8nPdL6U+BHHSXvd0iDUigVOa5Tel7n5L4Q=";
> +  };
> +
> +  libpcap = stdenv.mkDerivation {

It shouldn't be a problem if we supply a lib with more features, right?
