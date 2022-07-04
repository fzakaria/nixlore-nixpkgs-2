From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/openwebrx: add more codecs
Date: Mon, 04 Jul 2022 13:02:53 +0000
Message-ID: <180039.rc912983871@nixpkgs.nixlore.dev>
In-Reply-To: <180039.rc912899448@nixpkgs.nixlore.dev>
References: <180039@nixpkgs.nixlore.dev> <180039.rc912899448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180039#discussion_r912983871
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/m17-cxx-demod/default.nix b/pkgs/applications/radio/m17-cxx-demod/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  buildInputs = [ codec2 ];
> +
> +  meta = with lib; {
> +    description = "M17 Demodulator in C++";
> +    homepage = "https://github.com/mobilinkd/m17-cxx-demod";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ astro ];

We collectively maintain packages that are used in our shared infrastructure. See #178612
