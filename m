From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] online-judge-tools: init at 11.5.1
Date: Thu, 20 Jan 2022 23:44:14 +0000
Message-ID: <146267.rc789234951@nixpkgs.nixlore.dev>
In-Reply-To: <146267.patch.49156e2d1817@nixpkgs.nixlore.dev>
References: <146267@nixpkgs.nixlore.dev> <146267.patch.49156e2d1817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146267#discussion_r789234951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34375,4 +34375,6 @@ with pkgs;
>    honeytail = callPackage ../servers/tracing/honeycomb/honeytail { };
>  
>    honeyvent = callPackage ../servers/tracing/honeycomb/honeyvent { };
> +
> +  online-judge-tools = with python3.pkgs; toPythonApplication online-judge-tools;

Please sort this into a fitting category and sort there alphabetically.
