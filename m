From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mozc: init at unstable-2024-02-09, fcitx5-mozc: 2.26.4220.102 -> unstable-2024-02-09
Date: Mon, 01 Jul 2024 18:38:03 +0000
Message-ID: <251706.rc1661413045@nixpkgs.nixlore.dev>
In-Reply-To: <251706.patch.9a6b9b0de922@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev> <251706.patch.9a6b9b0de922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706#discussion_r1661413045
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mozc/default.nix b/pkgs/development/libraries/mozc/default.nix
> @@ -0,0 +1,241 @@
> [...]
> +      repo = "mozcdic-ut-sudachidict";
> +      name = repo;
> +      rev = "55f61c3fca81dec661c36c73eb29b2631c8ed618";
> +      hash = "sha256-gNnBcuVU1M7rllfZXIrLg7WYUhKqPJsUjR8Scnq3Fw8=";
> +    })
> +    (fetchurl rec {
> +      name = "jawiki";
> +      url = "https://dumps.wikimedia.org/${name}/20240120/${name}-20240120-all-titles-in-ns0.gz";

This link is dead. I think we'll need to revendor it to keep it alive, waybackmachine does not seem to like it. As far as I understand, revendoring should be fine under GFDL, see https://dumps.wikimedia.org/legal.html
