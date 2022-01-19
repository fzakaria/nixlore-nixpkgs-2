From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python39Packages.opensfm: init at 0.5.2
Date: Wed, 19 Jan 2022 17:52:18 +0000
Message-ID: <152957.rc788001693@nixpkgs.nixlore.dev>
In-Reply-To: <152957.rc787039991@nixpkgs.nixlore.dev>
References: <152957@nixpkgs.nixlore.dev> <152957.rc787039991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152957#discussion_r788001693
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    echo 'feature_type: SIFT' >> data/berlin/config.yaml
> +    echo 'feature_type: HAHOG' >> data/lund/config.yaml
> +  '';
> +  pythonImportsCheck = [ "opensfm" ];
> +  meta = {
> +    maintainers = [ lib.maintainers.SomeoneSerge ];
> +    license = lib.licenses.bsd2;
> +    description = "Open source Structure-from-Motion pipeline from Mapillary";

I've set the homepage and I'll try to find means to test the build under darwin - I think it should still work there too. If it does, I'll assign that and `linux-x86_64`
