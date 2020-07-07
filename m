From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softmaker-office: 1014 -> 1016
Date: Tue, 07 Jul 2020 06:45:28 +0000
Message-ID: <92525.rc450644054@nixpkgs.nixlore.dev>
In-Reply-To: <92525.patch.536eb48ca9fe@nixpkgs.nixlore.dev>
References: <92525@nixpkgs.nixlore.dev> <92525.patch.536eb48ca9fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92525#discussion_r450644054
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/softmaker/softmaker_office.nix b/pkgs/applications/office/softmaker/softmaker_office.nix
> @@ -8,7 +8,7 @@ callPackage ./generic.nix (args // rec {
>  
>    src = fetchurl {
>      url = "https://www.softmaker.net/down/softmaker-office-${edition}-${version}-amd64.tgz";
> -    sha256 = "0wqaxng6s7lxwz6v2j6y1m5h4g4v63m0lscj7l2fpx5ksjlamp55";
> +    sha256 = "0s8kzpc6w2cjkfqmhb2p1pkmkiq9vk9gnc7z2992kijaf9bwk3qz";

This means that they released a new version, the version should also be bumped up to 1016.

(Upstream makes tarball of the previous version a redirect to the new version, see: https://forum.softmaker.com/viewtopic.php?f=320&t=19327 )
