From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add python packages for fake-useragent, scrapy-fake-useragent, scrapy-deltafetch, scrapy-splash
Date: Fri, 12 Jun 2020 00:07:35 +0000
Message-ID: <90071.rc439135307@nixpkgs.nixlore.dev>
In-Reply-To: <90071.patch.146270ce40aa@nixpkgs.nixlore.dev>
References: <90071@nixpkgs.nixlore.dev> <90071.patch.146270ce40aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90071#discussion_r439135307
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fake-useragent/default.nix b/pkgs/development/python-modules/fake-useragent/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  buildInputs = [ six ];
> +
> +  checkInputs = [ pytest ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Up to date simple useragent faker with real world database";
> +    homepage = "https://github.com/hellysmile/fake-useragent";
> +    license = licenses.asl20;

would you mind adding yourself as maintainer of these packages?
