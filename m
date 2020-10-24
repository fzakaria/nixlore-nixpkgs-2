From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] transmission: use freeformType on settings and various fixes
Date: Sat, 24 Oct 2020 03:34:19 +0000
Message-ID: <96655.rc511293313@nixpkgs.nixlore.dev>
In-Reply-To: <96655.rc483061075@nixpkgs.nixlore.dev>
References: <96655@nixpkgs.nixlore.dev> <96655.rc483061075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96655#discussion_r511293313
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -27,45 +32,140 @@ in
>          Torrents are downloaded to ${homeDir}/${downloadsDir} by default and are

I've changed to use `<xref linkend="opt-services.transmission.home"/>`
