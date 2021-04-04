From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.5.0
Date: Sun, 04 Apr 2021 00:37:37 +0000
Message-ID: <97365.rc606727744@nixpkgs.nixlore.dev>
In-Reply-To: <97365.rc606701783@nixpkgs.nixlore.dev>
References: <97365@nixpkgs.nixlore.dev> <97365.rc606701783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97365#discussion_r606727744
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/protege/default.nix b/pkgs/applications/science/logic/protege/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  # makeWrapper flags adapted from protege's run.sh script (see extracted sources)
> +  installPhase = ''
> +    mkdir -p $out/src
> +    mv * $out/src
> +
> +    mkdir -p $out/bin
> +    makeWrapper ${jre}/bin/java $out/bin/${pname} \

Nice. Would you mind sharing your derivation?
