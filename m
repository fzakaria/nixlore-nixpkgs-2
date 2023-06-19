From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuic: init at 1.0.0
Date: Mon, 19 Jun 2023 09:31:03 +0000
Message-ID: <238489.rc1233784731@nixpkgs.nixlore.dev>
In-Reply-To: <238489.patch.88497d066bfd@nixpkgs.nixlore.dev>
References: <238489@nixpkgs.nixlore.dev> <238489.patch.88497d066bfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238489#discussion_r1233784731
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tuic/default.nix b/pkgs/tools/networking/tuic/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +      mainProgram = name;
> +      maintainers = with maintainers; [ oluceps ];
> +    };
> +  };
> +in
> +{
> +  server = buildTUIC "tuic-server";
> +  client = buildTUIC "tuic-client";

Maybe there is little benefit in splitting them into two packages?
