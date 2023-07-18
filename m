From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: init at 0.3.1
Date: Tue, 18 Jul 2023 16:32:59 +0000
Message-ID: <234672.rc1267032210@nixpkgs.nixlore.dev>
In-Reply-To: <234672.r1535461023@nixpkgs.nixlore.dev>
References: <234672@nixpkgs.nixlore.dev> <234672.r1535461023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234672#discussion_r1267032210
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/stalwart/jmap/default.nix b/pkgs/servers/mail/stalwart/jmap/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +      "sieve-rs-0.3.1" = "sha256-0LE98L7JEc6FObygIsln4Enw2kx8FnLotJ/fXGpc4E8=";
> +      "smtp-proto-0.1.1" = "sha256-HhKZQHQv3tMEfRZgCoAtyxVzwHbcB4FSjKlMoU1PkHg=";
> +    };
> +  };
> +
> +  PROTOC = "${protobuf}/bin/protoc";
> +  PROTOC_INCLUDE = "${protobuf}/include";
> +

```suggestion
  buildInputs = lib.optionals stdenv.isDarwin [ SystemConfiguration ];

```

also here
