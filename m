From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libuldaq: init at 1.2.0
Date: Tue, 06 Jul 2021 23:54:03 +0000
Message-ID: <129469.rc664946921@nixpkgs.nixlore.dev>
In-Reply-To: <129469.patch.37e62ac9f2e4@nixpkgs.nixlore.dev>
References: <129469@nixpkgs.nixlore.dev> <129469.patch.37e62ac9f2e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129469#discussion_r664946921
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuldaq/default.nix b/pkgs/development/libraries/libuldaq/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "0l9ima8ac99yd9vvjvdrmacm95ghv687wiy39zxm00cmghcfv3vj";
> +  };
> +
> +  patches = [ ./0001-uldaq.patch ];
> +
> +  nativeBuildInputs = with pkgs; [ autoreconfHook ];
> +
> +  buildInputs = with pkgs; [ libusb1 ];

```suggestion
  nativeBuildInputs = [ autoreconfHook ];

  buildInputs = [ libusb1 ];
```
