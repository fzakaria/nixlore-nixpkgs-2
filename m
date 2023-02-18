From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librtlsdr: remove
Date: Sat, 18 Feb 2023 10:52:49 +0000
Message-ID: <216931.rc1110981209@nixpkgs.nixlore.dev>
In-Reply-To: <216931.patch.e9de8b97840b@nixpkgs.nixlore.dev>
References: <216931@nixpkgs.nixlore.dev> <216931.patch.e9de8b97840b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216931#discussion_r1110981209
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -813,6 +813,7 @@ mapAliases ({
>    libressl_3_2 = throw "'libressl_3_2' has reached end-of-life "; # Added 2022-03-19
>    librevisa = throw "librevisa has been removed because its website and source have disappeared upstream"; # Added 2022-09-23
>    librsync_0_9 = throw "librsync_0_9 has been removed"; # Added 2021-07-24
> +  librtlsdr = throw "librtlsdr is now called rtl-sdr";

The EditorConfig check is failing due to a trailing whitespace.
