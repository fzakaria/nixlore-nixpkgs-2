From: "nullishamy" <nullishamy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owofetch: init at 0.3.1
Date: Sun, 02 Oct 2022 18:43:27 +0000
Message-ID: <194070.rc985279581@nixpkgs.nixlore.dev>
In-Reply-To: <194070.rc985277485@nixpkgs.nixlore.dev>
References: <194070@nixpkgs.nixlore.dev> <194070.rc985277485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194070#discussion_r985279581
X-GitHub-Login: nullishamy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/owofetch/default.nix b/pkgs/tools/misc/owofetch/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-rfN4QERs1H1G7ZZim//78vlxbYfU4Cx7SYYUz/QLKeU=";
> +
> +  meta = with lib; {
> +    description = "Alternative to *fetch, uwuifies all stats";
> +    homepage = "https://github.com/netthier/owofetch-rs";
> +    license = licenses.gpl3;

As far as I can tell, this is a `gpl3Only` project. I'm not familiar at all with the GPL licenses, could you confirm if that is the case? I'll push a fix after that.
