From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] nixified-ai
Date: Sat, 14 Oct 2023 01:04:59 +0000
Message-ID: <260968.rc1359023207@nixpkgs.nixlore.dev>
In-Reply-To: <260968.patch.8496f77e66be@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev> <260968.patch.8496f77e66be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968#discussion_r1359023207
X-GitHub-Login: pbsds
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

I don't mind the maintainership, but is this perchance a package i packaged for an older version of gradio? A newer version is merged [here](https://github.com/NixOS/nixpkgs/pull/241558) which does not require analtics-python
