From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-ews: init at 3.36.4
Date: Sun, 05 Jul 2020 16:11:21 +0000
Message-ID: <91504.rc449893638@nixpkgs.nixlore.dev>
In-Reply-To: <91504.patch.150aa2cba3cf@nixpkgs.nixlore.dev>
References: <91504@nixpkgs.nixlore.dev> <91504.patch.150aa2cba3cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91504#discussion_r449893638
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/evolution/evolution-ews/default.nix b/pkgs/applications/networking/mailreaders/evolution/evolution-ews/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    updateScript = gnome3.updateScript {
> +      packageName = "evolution-ews";
> +    };
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "Evolution connector for Microsoft Exchange Server protocols.";
> +    license = licenses.lgpl2;

Since we cannot represent that using attribute.

```suggestion
    license = "LGPL-2.1-only OR LGPL-3.0-only"; # https://gitlab.gnome.org/GNOME/evolution-ews/issues/111
```
