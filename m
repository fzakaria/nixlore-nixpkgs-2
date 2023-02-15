From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnss-share: init at 0.6
Date: Wed, 15 Feb 2023 08:33:17 +0000
Message-ID: <216445.rc1106803017@nixpkgs.nixlore.dev>
In-Reply-To: <216445.patch.232006fbe6bb@nixpkgs.nixlore.dev>
References: <216445@nixpkgs.nixlore.dev> <216445.patch.232006fbe6bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216445#discussion_r1106803017
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gnss-share/default.nix b/pkgs/servers/gnss-share/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +      gnss-share is an app that facilitates sharing GNSS location data with multiple
> +      clients, while providing a way to perform device-specific setup beforehand. For
> +      some devices, it can also manage loading and storing A-GPS data.
> +
> +      This is meant to replace things like gpsd, and gps-share, and work together
> +      with geoclue* or other clients that support fetching NMEA location data over
> +      sockets.
> +    '';

This results in the failure of the meta check since the expected type for `description` and `longDescription` is string.
