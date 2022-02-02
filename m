From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Wed, 02 Feb 2022 13:31:31 +0000
Message-ID: <141883.rc797608836@nixpkgs.nixlore.dev>
In-Reply-To: <141883.patch.70cffc4f08b1@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.patch.70cffc4f08b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r797608836
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qarma/default.nix b/pkgs/tools/misc/qarma/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = pname;
> +    rev = "6ee1a72635d0f7974a4e38c348a511f12b593043";
> +    sha256 = "P4Hc2Q3id2M9XGexic4hoPTngdV/hYcaizUuc06LuHU=";
> +  };
> +
> +  buildInputs = [
> +    qtbase
> +  ] ++ lib.optionals (lib.versions.major qtbase.version == "5") [

If we need this more often we should passthru it from qtbase.
