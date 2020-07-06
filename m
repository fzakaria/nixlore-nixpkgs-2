From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.pygls: 0.8.1 -> 0.9.0
Date: Mon, 06 Jul 2020 20:28:19 +0000
Message-ID: <92495.rc450462095@nixpkgs.nixlore.dev>
In-Reply-To: <92495.patch.37ceb286124a@nixpkgs.nixlore.dev>
References: <92495@nixpkgs.nixlore.dev> <92495.patch.37ceb286124a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92495#discussion_r450462095
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygls/default.nix b/pkgs/development/python-modules/pygls/default.nix
> @@ -4,14 +4,14 @@
> [...]
>      owner = "openlawlibrary";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "1853rfdks5n8nw6ig96j7his5kqd75hrvzvd0win4niycaqsag6m";
> +    sha256 = "1wfp4hjin1mb6nkzhpfh5v8q8rwvn9zh0mwwj4dlxkqx5lp272hl";
>    };
>  
>    postPatch = ''

It appears that this patch is no longer needed, 0.9.0 now builds without it.
