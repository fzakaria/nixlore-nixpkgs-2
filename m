From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knockknock: enable on darwin
Date: Fri, 12 Nov 2021 14:14:40 +0000
Message-ID: <145469.rc748318040@nixpkgs.nixlore.dev>
In-Reply-To: <145469.rc747823488@nixpkgs.nixlore.dev>
References: <145469@nixpkgs.nixlore.dev> <145469.rc747823488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145469#discussion_r748318040
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/knockknock/default.nix b/pkgs/tools/security/knockknock/default.nix
> @@ -26,9 +25,8 @@ in python2Packages.buildPythonApplication rec {
>    meta = with lib; {
>      description = "Simple, secure port knocking daemon and client written in Python";
>      homepage    = "http://www.thoughtcrime.org/software/knockknock/";
> -    license     = licenses.gpl3;
> +    license     = licenses.gpl3Plus;
>      maintainers = with maintainers; [ copumpkin ];

OK, added.
