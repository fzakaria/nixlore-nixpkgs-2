From: "giang-nghg" <giang-nghg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Jellyfish: init at 2.3.0
Date: Fri, 19 Nov 2021 14:30:02 +0000
Message-ID: <143066.rc753238366@nixpkgs.nixlore.dev>
In-Reply-To: <143066.rc753149256@nixpkgs.nixlore.dev>
References: <143066@nixpkgs.nixlore.dev> <143066.rc753149256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143066#discussion_r753238366
X-GitHub-Login: giang-nghg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/jellyfish/default.nix b/pkgs/applications/science/biology/jellyfish/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    pname = "jellyfish";
> +    version = "2.3.0";
> +
> +    src = fetchurl {
> +        url = "https://github.com/gmarcais/Jellyfish/releases/download/v${version}/${pname}-${version}.tar.gz";
> +        sha256 = "e195b7cf7ba42a90e5e112c0ed27894cd7ac864476dc5fb45ab169f5b930ea5a";
> +    };
> +

@SuperSandro2000 It seems Nix automatically runs `configure` and `make`? This is all I need to do on Linux to get it built and symlinked :thinking:
