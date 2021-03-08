From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sidequest: 0.10.11 -> 0.10.19
Date: Mon, 08 Mar 2021 18:23:22 +0000
Message-ID: <115412.rc589647807@nixpkgs.nixlore.dev>
In-Reply-To: <115412.patch.d51ffb67e7f6@nixpkgs.nixlore.dev>
References: <115412@nixpkgs.nixlore.dev> <115412.patch.d51ffb67e7f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115412#discussion_r589647807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sidequest/default.nix b/pkgs/applications/misc/sidequest/default.nix
> @@ -15,8 +15,8 @@
>        inherit pname version;
>  
>        src = fetchurl {
> -        url = "https://github.com/the-expanse/SideQuest/releases/download/v${version}/SideQuest-${version}.tar.xz";
> -        sha256 = "0fw952kdh1gn00y6sx2ag0rnb2paxq9ikg4bzgmbj7rrd1c6l2k9";
> +        url = "https://github.com/SideQuestVR/SideQuest/releases/download/v${version}/SideQuest-${version}.tar.xz";

Can you update the links in meta, too?
