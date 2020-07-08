From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-ews: init at 3.36.4
Date: Wed, 08 Jul 2020 06:29:10 +0000
Message-ID: <91504.rc451311573@nixpkgs.nixlore.dev>
In-Reply-To: <91504.rc451308601@nixpkgs.nixlore.dev>
References: <91504@nixpkgs.nixlore.dev> <91504.rc451308601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91504#discussion_r451311573
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/evolution/evolution-ews/default.nix b/pkgs/applications/networking/mailreaders/evolution/evolution-ews/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +   passthru = {
> +    updateScript = gnome3.updateScript {
> +      packageName = "evolution-ews";
> +    };
> +  };
> +
> +  meta = with stdenv.lib; {

There is this Gnome Wiki https://wiki.gnome.org/Apps/Evolution/EWS but I don't think it is worth adding since it is more like a todo list for evolution-ews
