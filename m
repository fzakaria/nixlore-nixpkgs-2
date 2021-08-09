From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Evolution etesync
Date: Mon, 09 Aug 2021 11:56:47 +0000
Message-ID: <130686.rc685129374@nixpkgs.nixlore.dev>
In-Reply-To: <130686.patch.6883e890c641@nixpkgs.nixlore.dev>
References: <130686@nixpkgs.nixlore.dev> <130686.patch.6883e890c641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130686#discussion_r685129374
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/evolution/evolution-etesync/default.nix b/pkgs/applications/networking/mailreaders/evolution/evolution-etesync/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    evolution
> +    sqlite
> +    libgdata
> +    gtk3
> +    webkitgtk
> +    libmspack
> +    libetebase
> +    autoPatchelfHook

This should go into `nativeBuildInputs`.
