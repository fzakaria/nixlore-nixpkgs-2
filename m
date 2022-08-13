From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dodo: init at 2022-08-13
Date: Sat, 13 Aug 2022 15:44:02 +0000
Message-ID: <186415.rc945161681@nixpkgs.nixlore.dev>
In-Reply-To: <186415.patch.3bd93002e2ec@nixpkgs.nixlore.dev>
References: <186415@nixpkgs.nixlore.dev> <186415.patch.3bd93002e2ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186415#discussion_r945161681
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/dodo/default.nix b/pkgs/applications/networking/mailreaders/dodo/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    pyqt5_sip
> +    pyqtwebengine
> +  ];
> +
> +  meta = with lib; {
> +    description = "A graphical, hackable email client based on notmuch ";
> +    homepage = "https://github.com/akissinger/dodo";
> +    license = licenses.gpl3;

Please consult [this](https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206) and change the license attribute accordingly.
