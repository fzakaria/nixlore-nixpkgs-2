From: "dag-h" <dag-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elektroid: init at 2.1
Date: Mon, 03 Oct 2022 11:22:09 +0000
Message-ID: <194130.rc985672137@nixpkgs.nixlore.dev>
In-Reply-To: <194130.rc985481013@nixpkgs.nixlore.dev>
References: <194130@nixpkgs.nixlore.dev> <194130.rc985481013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194130#discussion_r985672137
X-GitHub-Login: dag-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/elektroid/default.nix b/pkgs/applications/misc/elektroid/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    libzip
> +  ];
> +
> +  meta = with lib; {
> +    description = "Transfer application for Elektron devices";
> +    homepage = "https://github.com/dagargo/elektroid";
> +    maintainers = with maintainers; [ dag-h ];
> +    license = licenses.gpl3;

Thanks for the review! I fixed up the requested changes. What do I do with the new commits? Should they be squashed into one "elektroid: init at 2.1" commit and force-pushed to my fork?
