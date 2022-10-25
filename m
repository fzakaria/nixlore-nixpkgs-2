From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bottles: 2022.5.28-trento-3 -> 2022.10.14.1
Date: Tue, 25 Oct 2022 10:01:47 +0000
Message-ID: <196817.rc1004268938@nixpkgs.nixlore.dev>
In-Reply-To: <196817.rc1004076685@nixpkgs.nixlore.dev>
References: <196817@nixpkgs.nixlore.dev> <196817.rc1004076685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196817#discussion_r1004268938
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fvs/default.nix b/pkgs/development/python-modules/fvs/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    "fvs"
> +  ];
> +
> +  meta = with lib; {
> +    description = "File Versioning System with hash comparison and data storage to create unlinked states that can be deleted";
> +    homepage = "https://github.com/mirkobrombin/FVS";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ bryanasdev000 ];

No, I don't.
