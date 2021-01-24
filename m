From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] mutt: fix for CVE-2021-3181
Date: Sun, 24 Jan 2021 13:56:55 +0000
Message-ID: <110692.rc563296562@nixpkgs.nixlore.dev>
In-Reply-To: <110692.rc563294166@nixpkgs.nixlore.dev>
References: <110692@nixpkgs.nixlore.dev> <110692.rc563294166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110692#discussion_r563296562
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mutt/default.nix b/pkgs/applications/networking/mailreaders/mutt/default.nix
> @@ -40,6 +40,8 @@ stdenv.mkDerivation rec {
>        url = "https://gitlab.com/muttmua/mutt/-/commit/04b06aaa3e0cc0022b9b01dbca2863756ebbf59a.patch";
>        sha256 = "117mm757yj4k4cb9f1cmc9p0dqmi2mf92qsxvi8a794b9kdj5m2z";
>      })
> +    # CVE-2021-3181
> +    ./CVE-2021-3181.patch

Sure. It is 3 commits though, all 3 referenced by the CVE.
