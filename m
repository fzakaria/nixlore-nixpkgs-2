From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bubblemail: init at 1.2
Date: Wed, 16 Sep 2020 11:06:11 +0000
Message-ID: <96112.rc489352962@nixpkgs.nixlore.dev>
In-Reply-To: <96112.patch.c5057bd3ea48@nixpkgs.nixlore.dev>
References: <96112@nixpkgs.nixlore.dev> <96112.patch.c5057bd3ea48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96112#discussion_r489352962
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/bubblemail/default.nix b/pkgs/applications/networking/mailreaders/bubblemail/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  preFixup = ''
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +  '';
> +
> +  meta = with lib; {
> +    description = "A DBus service providing a list of the new and unread user’s mail from:";
> +    homepage = "http://bubblemail.free.fr/";
> +    license = licenses.gpl2;

`gpl3` is unclear, use `gpl3Plus` or `gpl3Only`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
