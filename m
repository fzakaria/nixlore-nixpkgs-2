From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] timeline: init at 2.4.0
Date: Fri, 23 Apr 2021 22:37:10 +0000
Message-ID: <120453.rc619527620@nixpkgs.nixlore.dev>
In-Reply-To: <120453.patch.ae6f8f926e15@nixpkgs.nixlore.dev>
References: <120453@nixpkgs.nixlore.dev> <120453.patch.ae6f8f926e15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120453#discussion_r619527620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/timeline/default.nix b/pkgs/applications/office/timeline/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +      terminal = false;
> +      exec = "timeline";
> +      categories = "Office;Calendar;";
> +    })
> +  ];
> +
> +  dontBuild = true;
> +  doCheck = false;

Please add a comment why you disabled tests.
