From: "haras-unicorn" <haras-unicorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] nixified-ai
Date: Sat, 14 Oct 2023 14:50:09 +0000
Message-ID: <260968.rc1359431908@nixpkgs.nixlore.dev>
In-Reply-To: <260968.rc1359023207@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev> <260968.rc1359023207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968#discussion_r1359431908
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/analytics-python/default.nix b/pkgs/development/python-modules/analytics-python/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    "analytics.version"
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://segment.com/libraries/python";
> +    description = "Hassle-free way to integrate analytics into any python application";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ pbsds ];

ok i just added all the packages that were in nixified ai but not in nixpkgs and ill review later what is needed
i still have to figure out some things about the nixified-ai flake so it might take some time
