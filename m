From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pufferpanel: 2.2.0 -> v2.6.6
Date: Fri, 10 Mar 2023 08:31:12 +0000
Message-ID: <220407.rc1132083104@nixpkgs.nixlore.dev>
In-Reply-To: <220407.rc1131829498@nixpkgs.nixlore.dev>
References: <220407@nixpkgs.nixlore.dev> <220407.rc1131829498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220407#discussion_r1132083104
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pufferpanel/default.nix b/pkgs/servers/pufferpanel/default.nix
> @@ -2,23 +2,54 @@
> [...]
> +  ];
>  
>    src = fetchFromGitHub {
>      owner = "pufferpanel";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "1ifig8ckjlg47wj0lfk4q941dan7llb1i5l76akcpjq726b2j8lh";
> +    rev = "cd0016247711ce7197e0a141decc895119239ed5"; # "v${version}"

Done, set `…/v2.Hash=none` and added `-nixpkgs` suffix to version.
