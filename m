From: "robbins" <robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmcbeans: init at 1.4.0
Date: Wed, 31 Aug 2022 06:29:28 +0000
Message-ID: <188890.rc959203725@nixpkgs.nixlore.dev>
In-Reply-To: <188890.rc958859184@nixpkgs.nixlore.dev>
References: <188890@nixpkgs.nixlore.dev> <188890.rc958859184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188890#discussion_r959203725
X-GitHub-Login: robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/tmcbeans/default.nix b/pkgs/applications/editors/tmcbeans/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper unzip ];
> +  buildInputs = [ perl libicns imagemagick ];
> +
> +  meta = {
> +    description = "A customized version of the Netbeans IDE for Java, C, C++ and PHP with the Test My Code system installed";
> +    homepage = "https://www.mooc.fi";
> +    license = lib.licenses.asl20;

You're right, I don't know much at all about licensing honestly and I wasn't sure so I just kept it the same as the original Netbeans. I do see that [plugin itself](https://github.com/testmycode/tmc-netbeans) is GPLv2, but not sure how that would factor into this.
