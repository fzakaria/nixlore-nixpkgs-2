From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osrmt: init at 1.8, 1.8 -> unstable-04-24
Date: Mon, 09 May 2022 03:35:00 +0000
Message-ID: <163400.rc867608268@nixpkgs.nixlore.dev>
In-Reply-To: <163400.rc867555662@nixpkgs.nixlore.dev>
References: <163400@nixpkgs.nixlore.dev> <163400.rc867555662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163400#discussion_r867608268
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/engineering/osrmt/default.nix b/pkgs/applications/science/engineering/osrmt/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    })
> +  ];
> +
> +  meta = with lib; {
> +    description = "Requirements specification and management tool";
> +    homepage = "https://github.com/osrmt/osrmt";
> +    changelog = "https://github.com/osrmt/osrmt/releases";
> +    license = licenses.gpl2;

@SuperSandro2000 actually, that license is just a verbatim copy with no modifications from the original license file. Instead, the license recommends the licensor to be explicit about this by modifying the text / adding a note. Since there's none of that, it is wrong to interpret it as either gpl2Only or gpl2Plus. So, it it just gpl2.
