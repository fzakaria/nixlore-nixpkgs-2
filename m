From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwc: Init at 1.0.4
Date: Fri, 27 Nov 2020 13:56:19 +0000
Message-ID: <105144.rc531616387@nixpkgs.nixlore.dev>
In-Reply-To: <105144.patch.58fd07cc7b7e@nixpkgs.nixlore.dev>
References: <105144@nixpkgs.nixlore.dev> <105144.patch.58fd07cc7b7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105144#discussion_r531616387
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/uwc/default.nix b/pkgs/tools/text/uwc/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  meta = with lib; {
> +    description = "Like wc, but unicode-aware, and with per-line mode";
> +    homepage = "https://gitlab.com/dead10ck/uwc";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ShamrockLee ];
> +  };
> +}
> +

One final new line to much.
