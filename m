From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] discourse: Updates and fixes
Date: Tue, 06 Jul 2021 19:35:28 +0000
Message-ID: <129464.rc664826970@nixpkgs.nixlore.dev>
In-Reply-To: <129464.patch.d3bc5d5b7a9e@nixpkgs.nixlore.dev>
References: <129464@nixpkgs.nixlore.dev> <129464.patch.d3bc5d5b7a9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129464#discussion_r664826970
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/plugins/discourse-canned-replies/default.nix b/pkgs/servers/web-apps/discourse/plugins/discourse-canned-replies/default.nix
> @@ -1,11 +1,17 @@
> [...]
> -    sha256 = "0j10kxfr6v2rdd58smg2i7iac46z74qnnjk8b91jd1svazhis1ph";
> +    rev = "e67bab68594878f50b8fd8ca866f4c168fb37ea4";
> +    sha256 = "1gi1ivvqwijmcyyn3hmhfyz4slckm4dl7spkw4q7vyqx7gxmg5vn";
> +  };
> +  meta = with lib; {
> +    homepage = "https://github.com/discourse/discourse-canned-replies";
> +    maintainers = with maintainers; [ talyz ];
> +    license = licenses.gpl2;

gpl2Only: https://github.com/discourse/discourse-canned-replies/blob/main/package.json#L3
