From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad_1_0: init at 1.0.1
Date: Fri, 11 Dec 2020 23:34:42 +0000
Message-ID: <106454.rc541414616@nixpkgs.nixlore.dev>
In-Reply-To: <106454.rc541278821@nixpkgs.nixlore.dev>
References: <106454@nixpkgs.nixlore.dev> <106454.rc541278821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106454#discussion_r541414616
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6026,6 +6026,9 @@ in
>    nomad_0_12 = callPackage ../applications/networking/cluster/nomad/0.12.nix {
>      buildGoPackage = buildGo114Package;
>    };
> +  nomad_1_0 = callPackage ../applications/networking/cluster/nomad/1.0.nix {
> +    buildGoPackage = buildGo114Package;

Done. Thanks for the feedback.
