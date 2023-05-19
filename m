From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: 1.7.3331 -> 1.7.4554
Date: Fri, 19 May 2023 16:43:17 +0000
Message-ID: <219156.rc1199166862@nixpkgs.nixlore.dev>
In-Reply-To: <219156.patch.83ff7cdc656b@nixpkgs.nixlore.dev>
References: <219156@nixpkgs.nixlore.dev> <219156.patch.83ff7cdc656b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219156#discussion_r1199166862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rapidyaml/default.nix b/pkgs/development/libraries/rapidyaml/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake git ];
> +
> +  meta = with lib; {
> +    description = "A library to parse and emit YAML, and do it fast.";
> +    homepage = "https://github.com/biojppm/rapidyaml";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [  ];

This must be filled in
