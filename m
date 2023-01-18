From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonobus: init at 1.6.2
Date: Wed, 18 Jan 2023 09:48:56 +0000
Message-ID: <211341.rc1073313193@nixpkgs.nixlore.dev>
In-Reply-To: <211341.rc1073291180@nixpkgs.nixlore.dev>
References: <211341@nixpkgs.nixlore.dev> <211341.rc1073291180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211341#discussion_r1073313193
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonobus/default.nix b/pkgs/applications/audio/sonobus/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    ./install.sh "$out"
> +  '';
> +
> +  meta = with lib; {
> +    description = "High-quality network audio streaming";
> +    homepage = "https://sonobus.net/";
> +    license = with licenses; [ gpl3Plus ];
> +    maintainers = with maintainers; [ PowerUser64 ];

I'm going to make this `platforms.unix` instead of just linux because it should work on darwin as well. (And I'm going to try and make it darwin-compatible.)
