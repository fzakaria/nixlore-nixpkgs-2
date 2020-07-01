From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PerconaToolkit: use shortenPerlShebang
Date: Wed, 01 Jul 2020 19:44:11 +0000
Message-ID: <91921.rc448579172@nixpkgs.nixlore.dev>
In-Reply-To: <91921.patch.0a612f423119@nixpkgs.nixlore.dev>
References: <91921@nixpkgs.nixlore.dev> <91921.patch.0a612f423119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91921#discussion_r448579172
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/Percona-Toolkit/default.nix b/pkgs/development/perl-modules/Percona-Toolkit/default.nix
> @@ -10,7 +10,10 @@ buildPerlPackage {
>      sha256 = "0xk4h4dzl80kf97lbx0nznx9ajrb6kkg7k3iwca3rj6f3rqggv9y";
>    };
>    outputs = [ "out" ];
> -  buildInputs = [ DBDmysql DBI IOSocketSSL TermReadKey ];
> +  buildInputs = [ DBDmysql DBI IOSocketSSL TermReadKey shortenPerlShebang ];

```suggestion
  nativeBuildInputs = [ shortenPerlShebang ];
  buildInputs = [ DBDmysql DBI IOSocketSSL TermReadKey ];
```
