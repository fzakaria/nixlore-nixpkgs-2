From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update liquidsoap to 2.0.5
Date: Fri, 08 Oct 2021 07:41:53 +0000
Message-ID: <140777.rc724775366@nixpkgs.nixlore.dev>
In-Reply-To: <140777@nixpkgs.nixlore.dev>
References: <140777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140777#discussion_r724775366
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/alsa/default.nix b/pkgs/development/ocaml-modules/alsa/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "savonet";
> +    repo = "ocaml-alsa";
> +    rev = version;
> +    sha256 = "1qy22g73qc311rmv41w005rdlj5mfnn4yj1dx1jhqzr31zixl8hj";
> +  };
> +
> +  buildInputs = [ dune-configurator ];
> +  propagatedBuildInputs = [ alsaLib ];

```suggestion
  propagatedBuildInputs = [ alsa-lib ];
```
