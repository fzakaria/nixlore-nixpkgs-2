From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-audit: 1.7.0 -> 2.2.0
Date: Thu, 13 Aug 2020 09:14:28 +0000
Message-ID: <94694.rc469812592@nixpkgs.nixlore.dev>
In-Reply-To: <94694.patch.4a966b35c11b@nixpkgs.nixlore.dev>
References: <94694@nixpkgs.nixlore.dev> <94694.patch.4a966b35c11b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94694#discussion_r469812592
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ssh-audit/default.nix b/pkgs/tools/security/ssh-audit/default.nix
> @@ -1,53 +1,44 @@
> [...]
> +    "test_not_connected_socket"
> +    "test_ssh2_server_simple"
> +  ];
>  
> -  meta = {
> +  meta = with lib; {
>      description = "Tool for ssh server auditing";
>      homepage = "https://github.com/arthepsy/ssh-audit";

Maybe change homepage to jtesta's fork, too?
