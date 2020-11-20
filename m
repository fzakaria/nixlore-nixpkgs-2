From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakounePlugins.openscad-kak: init at unstable-2020-11-16
Date: Fri, 20 Nov 2020 16:56:52 +0000
Message-ID: <103969.rc527827878@nixpkgs.nixlore.dev>
In-Reply-To: <103969.patch.08a6eed6240e@nixpkgs.nixlore.dev>
References: <103969@nixpkgs.nixlore.dev> <103969.patch.08a6eed6240e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103969#discussion_r527827878
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/plugins/openscad.kak.nix b/pkgs/applications/editors/kakoune/plugins/openscad.kak.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "openscad.kak";
> +    rev = "d9143d5e7834e3356b49720664d5647cab9db7cc";
> +    sha256 = "0j4dqhrn56z77hdalfdxagwz8h6nwr8s9i4w0bs2644k72lsm2ix";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share/kak/autoload/plugins/
> +    cp rc/openscad.kak $out/share/kak/autoload/plugins/

```suggestion
    install -Dm644 rc/openscad.kak -t $out/share/kak/autoload/plugins/
```
