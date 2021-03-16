From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] echidna: init at 1.7.2
Date: Tue, 16 Mar 2021 23:03:10 +0000
Message-ID: <106919.rc595598690@nixpkgs.nixlore.dev>
In-Reply-To: <106919.patch.af3e9c79eb9e@nixpkgs.nixlore.dev>
References: <106919@nixpkgs.nixlore.dev> <106919.patch.af3e9c79eb9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106919#discussion_r595598690
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/echidna/default.nix b/pkgs/tools/security/echidna/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +  preConfigure = "hpack";
> +  # tests require specific version of solc
> +  doCheck = false;
> +
> +  description = "A Fast Smart Contract Fuzzer";
> +  homepage = "https://github.com/crytic/echidna";
> +  license = lib.licenses.agpl3;

agpl3Plus or agpl3Only?
