From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeekscript: init at 1.2.1
Date: Tue, 28 Mar 2023 08:07:53 +0000
Message-ID: <223432.rc1150194876@nixpkgs.nixlore.dev>
In-Reply-To: <223432.patch.97e9e9afceaa@nixpkgs.nixlore.dev>
References: <223432@nixpkgs.nixlore.dev> <223432.patch.97e9e9afceaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223432#discussion_r1150194876
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/zeekscript/default.nix b/pkgs/tools/security/zeekscript/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "A Zeek script formatter and analyzer";
> +    homepage = "https://github.com/zeek/zeekscript";
> +    changelog = "https://github.com/zeek/zeekscript/blob/v${version}/CHANGES";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ fab ];

You can add me to the maintainer list.
