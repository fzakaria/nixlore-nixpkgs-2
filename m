From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] streamdeck-ui: init at 2.0.4
Date: Fri, 08 Jul 2022 18:43:45 +0000
Message-ID: <177240.rc917061132@nixpkgs.nixlore.dev>
In-Reply-To: <177240.patch.38cc2b70ef3a@nixpkgs.nixlore.dev>
References: <177240@nixpkgs.nixlore.dev> <177240.patch.38cc2b70ef3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177240#discussion_r917061132
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/streamdeck-ui/default.nix b/pkgs/applications/misc/streamdeck-ui/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    inherit version;
> +    sha256 = "650bef0da4957e0d2e2b4cd9c74a55715bcf1526d9ef2cdd04271364117a5845";
> +  };
> +
> +  # Add udev rules to allow non-root access to the Stream Deck.
> +  # To enable these rules on NixOS, add this to your system configuration:
> +  #
> +  #     services.udev.packages = [ pkgs.streamdeck-ui ];

That should either be a module or be in the longDescription so that it can be easily found.
