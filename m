From: "maaslalani" <maaslalani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slides: init at 0.2.0
Date: Wed, 09 Jun 2021 13:55:13 +0000
Message-ID: <126299.rc648326679@nixpkgs.nixlore.dev>
In-Reply-To: <126299.rc648297320@nixpkgs.nixlore.dev>
References: <126299@nixpkgs.nixlore.dev> <126299.rc648297320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126299#discussion_r648326679
X-GitHub-Login: maaslalani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/slides/default.nix b/pkgs/applications/misc/slides/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  buildFlagsArray = [ "-ldflags= -s -w -X=main.Version=${version}" ];
> +
> +  meta = with lib; {
> +    description = "Terminal based presentation tool";
> +    homepage = "https://github.com/maaslalani/slides";
> +    license = licenses.mit;
> +    maintainers = [];

👍 set
