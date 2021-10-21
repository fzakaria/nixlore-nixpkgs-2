From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.extructures: init at 0.3.0
Date: Thu, 21 Oct 2021 08:02:56 +0000
Message-ID: <142247.rc733420078@nixpkgs.nixlore.dev>
In-Reply-To: <142247.rc733385561@nixpkgs.nixlore.dev>
References: <142247@nixpkgs.nixlore.dev> <142247.rc733385561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142247#discussion_r733420078
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/deriving/default.nix b/pkgs/development/coq-modules/deriving/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  inherit version;
> +  defaultVersion = with versions; switch coq.coq-version [
> +    { case = range "8.11" "8.14"; out = "0.1.0"; }
> +  ] null;
> +
> +  releaseRev = v: "v${v}";
> +
> +  release."0.1.0".sha256 = "sha256:11crnjm8hyis1qllkks3d7r07s1rfzwvyvpijya3s6iqfh8c7xwh";

My understanding is that there is some people who do not like them because, as they do not like them, they have to fight against them.
