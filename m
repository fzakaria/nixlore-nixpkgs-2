From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mozc: init at unstable-2024-02-09, fcitx5-mozc: 2.26.4220.102 -> unstable-2024-02-09
Date: Wed, 11 Sep 2024 14:52:25 +0000
Message-ID: <251706.rc1754833968@nixpkgs.nixlore.dev>
In-Reply-To: <251706.rc1661413045@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev> <251706.rc1661413045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706#discussion_r1754833968
X-GitHub-Login: musjj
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

I made a repository that automatically archives it, so that that this package can lock on a specific revision: https://github.com/musjj/jawiki-archive
