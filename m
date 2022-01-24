From: "fps" <fps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blop-plugins: init at 0.2.8
Date: Mon, 24 Jan 2022 15:52:56 +0000
Message-ID: <152820.rc790880671@nixpkgs.nixlore.dev>
In-Reply-To: <152820.rc789011798@nixpkgs.nixlore.dev>
References: <152820@nixpkgs.nixlore.dev> <152820.rc789011798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152820#discussion_r790880671
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/blop-plugins/default.nix b/pkgs/applications/audio/blop-plugins/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +        variable pulse and slope-variable triangle waves, principally for use with one of
> +        the many modular software synthesisers available. They are wavetable based, and
> +        are designed to produce output with harmonic content as high as possible over a
> +        wide pitch range. Additionally, there are a few extra plugins to assist in
> +        building synthesis networks.
> +    '';
> +    homepage = "http://blop.sourceforge.net/index.html";
> +    license = licenses.gpl3;

It's actually gpl2Plust. I changed it! Thanks for the eagle eyes :)
