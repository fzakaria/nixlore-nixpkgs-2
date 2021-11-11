From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knockknock: enable on darwin
Date: Thu, 11 Nov 2021 21:19:18 +0000
Message-ID: <145469.rc747823488@nixpkgs.nixlore.dev>
In-Reply-To: <145469.patch.57c2d2787682@nixpkgs.nixlore.dev>
References: <145469@nixpkgs.nixlore.dev> <145469.patch.57c2d2787682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145469#discussion_r747823488
X-GitHub-Login: thiagokokada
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

```suggestion
    maintainers = with maintainers; [ copumpkin ];
    platforms   = platforms.unix;
```
