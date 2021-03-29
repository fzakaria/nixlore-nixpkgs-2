From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knockpy: init at 5.0.0
Date: Mon, 29 Mar 2021 22:23:45 +0000
Message-ID: <117406.rc603652515@nixpkgs.nixlore.dev>
In-Reply-To: <117406.rc600386287@nixpkgs.nixlore.dev>
References: <117406@nixpkgs.nixlore.dev> <117406.rc600386287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117406#discussion_r603652515
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5717,6 +5717,8 @@ in
>  
>    knockknock = callPackage ../tools/security/knockknock { };
>  
> +  knockpy = python3Packages.callPackage ../tools/security/knockpy { };

Ah, you were talking about the dependencies and not `knockpy`. 

It looks like that a little over 100 packages are using `python3Packages.callPackage`. It's interesting that this is not causing issues in a larger scale. Could be that all those packages are well-maintained.
