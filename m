From: "vbrandl" <vbrandl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] psst: init at 0.1.0
Date: Mon, 28 Feb 2022 14:47:45 +0000
Message-ID: <151479.rc815955022@nixpkgs.nixlore.dev>
In-Reply-To: <151479.rc815901985@nixpkgs.nixlore.dev>
References: <151479@nixpkgs.nixlore.dev> <151479.rc815901985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151479#discussion_r815955022
X-GitHub-Login: vbrandl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/psst/default.nix b/pkgs/applications/audio/psst/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  meta = with lib; {
> +    description = "Fast and multi-platform Spotify client with native GUI";
> +    homepage = "https://github.com/jpochyla/psst";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.vbrandl ];
> +  };
> +
> +  buildInputs = with pkgs; [

Done in 32b11de94ff
