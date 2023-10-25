From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wordlists: init
Date: Wed, 25 Oct 2023 14:04:08 +0000
Message-ID: <260240.rc1371830089@nixpkgs.nixlore.dev>
In-Reply-To: <260240.patch.5897ae609173@nixpkgs.nixlore.dev>
References: <260240@nixpkgs.nixlore.dev> <260240.patch.5897ae609173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260240#discussion_r1371830089
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordlists/package.nix b/pkgs/by-name/wo/wordlists/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    seclists
> +    wfuzz
> +  ]
> +}:
> +
> +symlinkJoin rec {
> +  pname = "wordlists";
> +  version = "unstable-2023-10-10";

Is there any reason for this to be unstable if we are the one's maintaining it?
