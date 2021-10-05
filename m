From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2ray-domain-list-community: init at 20211005
Date: Tue, 05 Oct 2021 09:12:57 +0000
Message-ID: <140555.rc722045346@nixpkgs.nixlore.dev>
In-Reply-To: <140555.patch.aefde7c02ad5@nixpkgs.nixlore.dev>
References: <140555@nixpkgs.nixlore.dev> <140555.patch.aefde7c02ad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140555#discussion_r722045346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/v2ray-domain-list-community/default.nix b/pkgs/data/misc/v2ray-domain-list-community/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    sha256 = "sha256-sx+UtoLXjc+pV1t2FhJq7NsU3d3FM6Mb9kYqyWQBYrY=";
> +  };
> +  meta = with lib; {
> +    description = "community managed domain list";
> +    homepage = "https://github.com/v2fly/domain-list-community";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ nickcao ];
> +  };

All this does not belong into the let in.
