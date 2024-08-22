From: "arminius-smh" <arminius-smh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mozc: init at unstable-2024-02-09, fcitx5-mozc: 2.26.4220.102 -> unstable-2024-02-09
Date: Thu, 22 Aug 2024 09:21:55 +0000
Message-ID: <251706.rc1726685645@nixpkgs.nixlore.dev>
In-Reply-To: <251706.rc1661413045@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev> <251706.rc1661413045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706#discussion_r1726685645
X-GitHub-Login: arminius-smh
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

I also tried it with waybackmachine and it worked just fine
https://web.archive.org/web/20240822091528/https://dumps.wikimedia.org/jawiki/20240801/jawiki-20240801-all-titles-in-ns0.gz
