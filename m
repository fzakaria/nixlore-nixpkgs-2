From: "hirenashah" <hirenashah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxefmsynth: init at 1.3.5
Date: Sat, 09 Jan 2021 18:03:27 +0000
Message-ID: <108859.rc554454843@nixpkgs.nixlore.dev>
In-Reply-To: <108859.rc554445541@nixpkgs.nixlore.dev>
References: <108859@nixpkgs.nixlore.dev> <108859.rc554445541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108859#discussion_r554454843
X-GitHub-Login: hirenashah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/oxefmsynth/default.nix b/pkgs/applications/audio/oxefmsynth/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/oxesoft/oxefmsynth";
> +    description = "An open source VST 2.4 instrument plugin.";
> +    maintainers = [ maintainers.hirenashah ];
> +    platforms = platforms.linux;
> +    license = licenses.gpl3;

Fixed.
