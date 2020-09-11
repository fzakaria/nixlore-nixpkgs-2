From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.tmpfiles: add structured attrs
Date: Fri, 11 Sep 2020 06:24:50 +0000
Message-ID: <97702.rc486799565@nixpkgs.nixlore.dev>
In-Reply-To: <97702.patch.2a6679418677@nixpkgs.nixlore.dev>
References: <97702@nixpkgs.nixlore.dev> <97702.patch.2a6679418677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97702#discussion_r486799565
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -746,6 +746,86 @@ in
> [...]
> 
> +    systemd.tmpfiles.paths = mkOption {
> +      description = ''
> +        Rules for creating and cleaning up temporary files
> +        automatically. See
> +        <citerefentry><refentrytitle>tmpfiles.d</refentrytitle><manvolnum>5</manvolnum></citerefentry>
> +        for the exact format.
> +      '';

The description should distinguish itself from `systemd.tmpfiles.rules` - `rules` is an array and this one isn't.
