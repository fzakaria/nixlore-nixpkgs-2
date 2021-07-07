From: "simonkampe" <simonkampe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libuldaq: init at 1.2.0
Date: Wed, 07 Jul 2021 07:27:42 +0000
Message-ID: <129469.rc665113318@nixpkgs.nixlore.dev>
In-Reply-To: <129469.rc664946973@nixpkgs.nixlore.dev>
References: <129469@nixpkgs.nixlore.dev> <129469.rc664946973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129469#discussion_r665113318
X-GitHub-Login: simonkampe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuldaq/default.nix b/pkgs/development/libraries/libuldaq/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  patches = [ ./0001-uldaq.patch ];
> +
> +  nativeBuildInputs = with pkgs; [ autoreconfHook ];
> +
> +  buildInputs = with pkgs; [ libusb1 ];
> +
> +  meta = {

Fixed
