From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Hydras & Co. 0.6 release.
Date: Sun, 20 Feb 2022 12:33:52 +0000
Message-ID: <160479.rc810618919@nixpkgs.nixlore.dev>
In-Reply-To: <160479.rc810537236@nixpkgs.nixlore.dev>
References: <160479@nixpkgs.nixlore.dev> <160479.rc810537236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160479#discussion_r810618919
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/LibHyps/default.nix b/pkgs/development/coq-modules/LibHyps/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  owner = "Matafou";
> +  inherit version;
> +  defaultVersion = if (versions.range "8.11" "8.15") coq.version then "2.0.4.1" else null;
> +  release = {
> +    "2.0.4.1".sha256 = "09p89701zhrfdmqlpxw3mziw8yylj1w1skb4b0xpbdwd1vsn4k3h";
> +  };
> +
> +  configurePhase = "./configure.sh";

Note that this was part of #157987. I've updated that one and rebased this one on top.
