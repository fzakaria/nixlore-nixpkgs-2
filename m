From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-review: 2.7.0 -> 2.8.0, add figsoda as a maintainer
Date: Sat, 24 Dec 2022 02:24:38 +0000
Message-ID: <207429.rc1056716104@nixpkgs.nixlore.dev>
In-Reply-To: <207429.rc1056714815@nixpkgs.nixlore.dev>
References: <207429@nixpkgs.nixlore.dev> <207429.rc1056714815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207429#discussion_r1056716104
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nixpkgs-review/default.nix b/pkgs/tools/package-management/nixpkgs-review/default.nix
> @@ -37,7 +37,8 @@ python3.pkgs.buildPythonApplication rec {
>    meta = with lib; {
>      description = "Review pull-requests on https://github.com/NixOS/nixpkgs";
>      homepage = "https://github.com/Mic92/nixpkgs-review";
> +    changelog = "https://github.com/Mic92/nixpkgs-review/releases/tag/${version}";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ mic92 SuperSandro2000 ];
> +    maintainers = with maintainers; [ figsoda mic92 SuperSandro2000 ];

any reasons to do this? I just sorted it alphabetically
