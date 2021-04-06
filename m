From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.5.0
Date: Tue, 06 Apr 2021 05:00:13 +0000
Message-ID: <97365.rc607503221@nixpkgs.nixlore.dev>
In-Reply-To: <97365.rc606701783@nixpkgs.nixlore.dev>
References: <97365@nixpkgs.nixlore.dev> <97365.rc606701783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97365#discussion_r607503221
X-GitHub-Login: mgttlinger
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

@JonathanReeve I could share it but it basically is the same as this derivation with the changed `installPhase` as described above
