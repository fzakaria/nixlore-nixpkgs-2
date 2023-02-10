From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailman: 3.3.5 -> 3.3.8
Date: Fri, 10 Feb 2023 19:28:54 +0000
Message-ID: <212926.rc1103153767@nixpkgs.nixlore.dev>
In-Reply-To: <212926.rc1102893752@nixpkgs.nixlore.dev>
References: <212926@nixpkgs.nixlore.dev> <212926.rc1102893752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212926#discussion_r1103153767
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailman/package.nix b/pkgs/servers/mail/mailman/package.nix
> @@ -33,6 +39,8 @@ buildPythonPackage rec {
>      zope_configuration
>    ];
>  
> +  checkInputs = [ docutils sphinx ];

done
