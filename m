From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatweb: init at 0.5.5
Date: Sun, 03 Apr 2022 17:08:57 +0000
Message-ID: <166870.rc841251313@nixpkgs.nixlore.dev>
In-Reply-To: <166870.rc841219198@nixpkgs.nixlore.dev>
References: <166870@nixpkgs.nixlore.dev> <166870.rc841219198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166870#discussion_r841251313
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11106,6 +11106,8 @@ with pkgs;
>  
>    wf-recorder = callPackage ../applications/video/wf-recorder { };
>  
> +  whatweb = callPackage ../tools/security/whatweb { };

It is used for pentesting. What would you recommend in this case?
