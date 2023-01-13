From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qdmr: init at 0.11.2, added janik as maintainer
Date: Fri, 13 Jan 2023 16:58:49 +0000
Message-ID: <209733.rc1069698203@nixpkgs.nixlore.dev>
In-Reply-To: <209733.rc1069666114@nixpkgs.nixlore.dev>
References: <209733@nixpkgs.nixlore.dev> <209733.rc1069666114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209733#discussion_r1069698203
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/qdmr/default.nix b/pkgs/applications/radio/qdmr/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    cmake
> +    wrapQtAppsHook
> +  ];
> +
> +  buildInputs = [
> +    libyamlcpp
> +    libusb1
> +    libsForQt5.qt5.qtlocation

Okay then I will do that, is there anything else I can improve? Also the developer of qdmr confirmed that the segfault issue when writing to the radio is a bug in qdmr. https://github.com/hmatuschek/qdmr/issues/275 and I can confirm that the patch fixed the issue
