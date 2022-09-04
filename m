From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muon: init at unstable-2022-09-24
Date: Sun, 04 Sep 2022 18:10:28 +0000
Message-ID: <169961.rc962350139@nixpkgs.nixlore.dev>
In-Reply-To: <169961.rc962324776@nixpkgs.nixlore.dev>
References: <169961@nixpkgs.nixlore.dev> <169961.rc962324776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169961#discussion_r962350139
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/muon/default.nix b/pkgs/development/tools/build-managers/muon/default.nix
> @@ -0,0 +1,142 @@
> [...]
> +
> +    runHook postCheck
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    stage-3/muon -C stage-3 install

installation is just a copy, no compilation needed.
